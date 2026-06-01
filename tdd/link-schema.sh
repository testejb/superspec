#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_SCHEMA_FILE="${SCRIPT_DIR}/schema.yaml"
SOURCE_TEMPLATES_DIR="${SCRIPT_DIR}/templates"

usage() {
  cat <<'EOF'
Usage:
  ./link-schema.sh [project-path] [schema-name]
  ./link-schema.sh [schema-name]
  ./link-schema.sh --force [project-path] [schema-name]

Examples:
  ./link-schema.sh /path/to/project
  ./link-schema.sh /path/to/project tdd
  (cd /path/to/project && /path/to/schema-repo/link-schema.sh)
  (cd /path/to/project && /path/to/schema-repo/link-schema.sh tdd-alt)

Behavior:
  - If the first positional argument is an existing directory, it is treated as the target project path.
  - Otherwise, the current working directory is treated as the target project path, and the first positional argument is treated as schema name.
  - If schema name is omitted, it is read from source schema.yaml.

Options:
  --force, -f  Replace existing target schema directory.
  --help, -h   Show this help message.
EOF
}

fail() {
  echo "Error: $*" >&2
  exit 1
}

read_default_schema_name() {
  python3 - <<'PY' "${SOURCE_SCHEMA_FILE}"
from pathlib import Path
import sys

schema_file = Path(sys.argv[1])
for line in schema_file.read_text(encoding="utf-8").splitlines():
    if line.startswith("name:"):
        print(line.split(":", 1)[1].strip())
        break
else:
    raise SystemExit("unable to find 'name:' in schema.yaml")
PY
}

ensure_source_layout() {
  [[ -f "${SOURCE_SCHEMA_FILE}" ]] || fail "source schema file not found: ${SOURCE_SCHEMA_FILE}"
  [[ -d "${SOURCE_TEMPLATES_DIR}" ]] || fail "source templates directory not found: ${SOURCE_TEMPLATES_DIR}"

  local template
  for template in proposal.md spec.md design.md tasks.md; do
    [[ -f "${SOURCE_TEMPLATES_DIR}/${template}" ]] || fail "missing source template: ${SOURCE_TEMPLATES_DIR}/${template}"
  done
}

remove_existing_target() {
  local target_dir="$1"
  if [[ -e "${target_dir}" || -L "${target_dir}" ]]; then
    rm -rf "${target_dir}"
  fi
}

create_symlink() {
  local source_path="$1"
  local link_path="$2"
  ln -s "${source_path}" "${link_path}"
}

main() {
  ensure_source_layout

  local force=false
  local positional=()
  while (($# > 0)); do
    case "$1" in
      --force|-f)
        force=true
        shift
        ;;
      --help|-h)
        usage
        exit 0
        ;;
      *)
        positional+=("$1")
        shift
        ;;
    esac
  done

  local target_project schema_name default_schema_name
  default_schema_name="$(read_default_schema_name)"

  case "${#positional[@]}" in
    0)
      target_project="$(pwd)"
      schema_name="${default_schema_name}"
      ;;
    1)
      if [[ -d "${positional[0]}" ]]; then
        target_project="$(cd "${positional[0]}" && pwd)"
        schema_name="${default_schema_name}"
      else
        target_project="$(pwd)"
        schema_name="${positional[0]}"
      fi
      ;;
    2)
      target_project="$(cd "${positional[0]}" && pwd)"
      schema_name="${positional[1]}"
      ;;
    *)
      usage
      fail "too many positional arguments"
      ;;
  esac

  [[ -d "${target_project}" ]] || fail "target project directory does not exist: ${target_project}"
  [[ -d "${target_project}/openspec" ]] || fail "target project must contain an openspec directory: ${target_project}/openspec"
  [[ -n "${schema_name}" ]] || fail "schema name must not be empty"

  local target_schema_dir target_templates_dir
  target_schema_dir="${target_project}/openspec/schemas/${schema_name}"
  target_templates_dir="${target_schema_dir}/templates"

  if [[ -e "${target_schema_dir}" || -L "${target_schema_dir}" ]]; then
    if [[ "${force}" == true ]]; then
      remove_existing_target "${target_schema_dir}"
    else
      fail "target schema directory already exists: ${target_schema_dir} (use --force to replace)"
    fi
  fi

  mkdir -p "${target_templates_dir}"

  create_symlink "${SOURCE_SCHEMA_FILE}" "${target_schema_dir}/schema.yaml"

  local template
  for template in proposal.md spec.md design.md tasks.md; do
    create_symlink "${SOURCE_TEMPLATES_DIR}/${template}" "${target_templates_dir}/${template}"
  done

  echo "Linked schema '${schema_name}' into project:"
  echo "  project: ${target_project}"
  echo "  target:  ${target_schema_dir}"
}

main "$@"
