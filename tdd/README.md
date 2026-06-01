# OpenSpec TDD Schema

Test-Driven Development workflow for OpenSpec using vertical slices (tracer bullets).

## Overview

This schema integrates TDD principles into OpenSpec's spec-driven workflow:

- **RED → GREEN → REFACTOR** cycle for each behavior
- **Vertical slices** - one behavior at a time, not horizontal
- **Test-first** - write failing test before implementation
- **Public interface testing** - tests verify behavior, not implementation

Inspired by [Matt Pocock's TDD skill](https://github.com/mattpocock/skills/tree/main/skills/engineering/tdd).

## Installation

### Option 1: Project-level (recommended)

Copy the schema to your project's OpenSpec schemas directory:

```bash
# From your project directory
cp -r /path/to/openspec-tdd-schema openspec/schemas/tdd
```

### Option 2: User-level (across all projects)

```bash
mkdir -p ~/.local/share/openspec/schemas/tdd
cp -r /path/to/openspec-tdd-schema/* ~/.local/share/openspec/schemas/tdd/
```

## Usage

### 1. Configure your project to use TDD schema

Edit `openspec/config.yaml`:

```yaml
schema: tdd

# Optional: Add TDD-specific context
context: |
  Tech stack: Your tech stack here
  Testing: Your test framework (Jest, xUnit, etc.)
  
  TDD Principles:
  - Tests describe behavior through public interfaces
  - One test at a time (vertical slices)
  - RED → GREEN → REFACTOR cycle
```

### 2. Create a new change

```bash
openspec new change your-feature-name
```

### 3. AI generates artifacts with TDD workflow

The AI will create:
- **proposal.md** - with testable acceptance criteria
- **specs/** - with test verification approach for each requirement
- **design.md** - with testability considerations
- **tasks.md** - with RED→GREEN→REFACTOR task pairs

### 4. Implement with TDD

Run `/opsx-apply` to implement. Each behavior follows:

```
Behavior 1:
  - RED: Write failing test
  - GREEN: Minimal implementation
  - REFACTOR: Clean up

Behavior 2:
  - RED: Write failing test
  - GREEN: Minimal implementation
  - REFACTOR: Clean up
```

## Key Principles

### Vertical Slices (Correct)

```
Behavior 1: test1 → impl1
Behavior 2: test2 → impl2
Behavior 3: test3 → impl3
```

### Horizontal Slices (Anti-Pattern - AVOID)

```
RED:   test1, test2, test3
GREEN: impl1, impl2, impl3
```

### Test Quality

- Tests describe **behavior**, not implementation
- Tests use **public interfaces** only
- Tests would **survive internal refactor**
- Test name describes **WHAT**, not **HOW**

## Example

See the [ArggonStores example](https://github.com/your-org/arg gonstores) for a complete walkthrough.

## Related

- [OpenSpec Documentation](https://github.com/Fission-AI/OpenSpec)
- [Matt Pocock TDD Skill](https://github.com/mattpocock/skills/tree/main/skills/engineering/tdd)
- [superpowers-bridge Schema](https://github.com/JiangWay/openspec-schemas) - Another community schema example

## License

MIT