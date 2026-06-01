#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
LINK_SCRIPT="${REPO_ROOT}/link-schema.sh"

fail() {
  echo "FAIL: $*" >&2
  exit 1
}

assert_exists() {
  local path="$1"
  [[ -e "${path}" ]] || fail "expected path to exist: ${path}"
}

assert_symlink_to() {
  local path="$1"
  local expected_target="$2"
  [[ -L "${path}" ]] || fail "expected symlink: ${path}"

  local actual_target
  actual_target="$(python3 - <<'PY' "${path}"
from pathlib import Path
import sys
print(Path(sys.argv[1]).resolve())
PY
)"

  [[ "${actual_target}" == "${expected_target}" ]] || fail "symlink ${path} resolved to ${actual_target}, expected ${expected_target}"
}

make_project() {
  local project_dir="$1"
  mkdir -p "${project_dir}/openspec"
  cat > "${project_dir}/openspec/config.yaml" <<'EOF'
schema: tdd
EOF
}

test_explicit_project_path() {
  local tmp_root project_dir
  tmp_root="$(mktemp -d)"
  project_dir="${tmp_root}/project-explicit"

  make_project "${project_dir}"

  "${LINK_SCRIPT}" "${project_dir}"

  assert_exists "${project_dir}/openspec/schemas/tdd"
  [[ ! -L "${project_dir}/openspec/schemas/tdd" ]] || fail "schema directory should be a real directory, not a symlink"

  assert_symlink_to "${project_dir}/openspec/schemas/tdd/schema.yaml" "${REPO_ROOT}/schema.yaml"
  assert_symlink_to "${project_dir}/openspec/schemas/tdd/templates/proposal.md" "${REPO_ROOT}/templates/proposal.md"
  assert_symlink_to "${project_dir}/openspec/schemas/tdd/templates/spec.md" "${REPO_ROOT}/templates/spec.md"
  assert_symlink_to "${project_dir}/openspec/schemas/tdd/templates/design.md" "${REPO_ROOT}/templates/design.md"
  assert_symlink_to "${project_dir}/openspec/schemas/tdd/templates/tasks.md" "${REPO_ROOT}/templates/tasks.md"

  rm -rf "${tmp_root}"
}

test_current_directory_mode() {
  local tmp_root project_dir schema_name
  tmp_root="$(mktemp -d)"
  project_dir="${tmp_root}/project-cwd"
  schema_name="tdd-alt"

  make_project "${project_dir}"

  (
    cd "${project_dir}"
    "${LINK_SCRIPT}" "${schema_name}"
  )

  assert_exists "${project_dir}/openspec/schemas/${schema_name}"
  assert_symlink_to "${project_dir}/openspec/schemas/${schema_name}/schema.yaml" "${REPO_ROOT}/schema.yaml"
  assert_symlink_to "${project_dir}/openspec/schemas/${schema_name}/templates/proposal.md" "${REPO_ROOT}/templates/proposal.md"

  rm -rf "${tmp_root}"
}

main() {
  [[ -x "${LINK_SCRIPT}" ]] || fail "missing executable script: ${LINK_SCRIPT}"

  test_explicit_project_path
  test_current_directory_mode

  echo "PASS: link-schema.sh"
}

main "$@"
