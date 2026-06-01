# Tasks: {{change_name}}

## TDD Workflow: RED → GREEN → REFACTOR

**CRITICAL: This workflow uses VERTICAL SLICES (tracer bullets)**

```
WRONG (horizontal slicing - DO NOT USE):
  RED:   test1, test2, test3
  GREEN: impl1, impl2, impl3

RIGHT (vertical slices - USE THIS):
  RED→GREEN→REFACTOR: test1→impl1
  RED→GREEN→REFACTOR: test2→impl2
  RED→GREEN→REFACTOR: test3→impl3
```

**Rules:**
1. Write ONE failing test (RED)
2. Write minimal code to pass (GREEN)
3. Refactor if needed, ensure tests pass
4. Only then move to next behavior

---

## Behavior 1: {{behavior_1_name}}

### Phase 1: RED - Write Failing Test

- [ ] **1.1** Write failing test in `tests/` or `__tests__/`
  - Test should describe BEHAVIOR, not implementation
  - Use public interface only
  - Test name should read like: "user can [do X]"
  - Location: 

- [ ] **1.2** Run test to confirm it FAILS
  - Expected: Test fails with meaningful error
  - NOT expected: Test passes (that means no implementation needed)

### Phase 2: GREEN - Make Test Pass

- [ ] **2.1** Write minimal implementation to pass the test
  - DO NOT anticipate future tests
  - DO NOT add extra features
  - Just enough to make current test pass

- [ ] **2.2** Run test to confirm it PASSES
  - Expected: Test passes
  - If fails: Fix implementation, not test

### Phase 3: REFACTOR - Improve

- [ ] **3.1** Refactor code for clarity
  - Extract duplication
  - Rename for clarity
  - Apply SOLID principles

- [ ] **3.2** Run ALL tests to ensure nothing broke
  - Expected: All tests still pass

---

## Behavior 2: {{behavior_2_name}}

### Phase 1: RED - Write Failing Test

- [ ] **1.1** Write failing test
- [ ] **1.2** Run test to confirm it FAILS

### Phase 2: GREEN - Make Test Pass

- [ ] **2.1** Write minimal implementation
- [ ] **2.2** Run test to confirm it PASSES

### Phase 3: REFACTOR - Improve

- [ ] **3.1** Refactor code
- [ ] **3.2** Run ALL tests

---

## Behavior 3: {{behavior_3_name}}

### Phase 1: RED - Write Failing Test

- [ ] **1.1** Write failing test
- [ ] **1.2** Run test to confirm it FAILS

### Phase 2: GREEN - Make Test Pass

- [ ] **2.1** Write minimal implementation
- [ ] **2.2** Run test to confirm it PASSES

### Phase 3: REFACTOR - Improve

- [ ] **3.1** Refactor code
- [ ] **3.2** Run ALL tests

---

## Verification

After completing all behaviors:

- [ ] Run full test suite: `npm test` / `dotnet test` / etc.
- [ ] All tests should pass
- [ ] Implementation matches acceptance criteria
- [ ] No implementation details leaked to tests

## Test Quality Checklist

- [ ] Tests describe BEHAVIOR, not implementation
- [ ] Tests use PUBLIC interfaces only
- [ ] Tests would survive internal refactor
- [ ] Test name describes WHAT, not HOW
- [ ] One logical assertion per test
- [ ] No mocking internal collaborators