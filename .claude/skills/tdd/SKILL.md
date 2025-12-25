---
name: tdd
description: Test-Driven Development in Phase 4 (after visual validation)
phase: 4
artifact: Test files
---

# TDD Skill

Write tests in Phase 4, AFTER visual design is validated.

## V8.2 Key Change

In V8.2, tests come in **Phase 4**, not Phase 2 or 3.

**Why?** Visual/UX iteration is fast and cheap. Don't slow it down with tests.
Once the user validates the visual design, THEN we write tests for the data layer.

## When Tests Apply

| Phase | Tests? | Why |
|-------|--------|-----|
| Phase 1 (Spec) | ❌ No | Just defining what to build |
| Phase 2 (Visual) | ❌ No | Fast iteration on look/feel |
| Phase 3 (Technical Design) | ❌ No | Just designing data models |
| Phase 4 (Build) | ✅ YES | Lock in behavior, then implement |
| Phase 5 (Verify) | Run tests | Prove everything works |

## What to Test

| Area | Test? | Why |
|------|-------|-----|
| Data models / types | ✅ Yes | Catch type errors |
| Storage CRUD operations | ✅ Yes | Core functionality |
| Business logic (calculations) | ✅ Yes | Correct math matters |
| API endpoints | ✅ Yes | Contract validation |
| Key user flows (E2E) | ✅ Key flows | Catch integration issues |
| Visual appearance | ❌ No | Can't test "looks good" |
| Layout/spacing | ❌ No | Human judgment |

## Phase 4 Workflow

1. **Write tests first** for data layer operations
2. **Run tests** - they should FAIL (no implementation yet)
3. **Implement** storage/backend to make tests pass
4. **Connect UI** to real data (replace mocks)
5. **Run tests** - they should PASS
6. **Add edge case tests** for robustness

## Test Structure

```typescript
describe('[Feature]', () => {
  describe('Data Layer', () => {
    describe('create[Entity]', () => {
      it('should create a new [entity] with valid data', () => {
        // Arrange
        const input = { name: 'Test', ... };
        
        // Act  
        const result = create[Entity](input);
        
        // Assert
        expect(result.id).toBeDefined();
        expect(result.name).toBe('Test');
      });
      
      it('should reject invalid data', () => {
        // Test validation
      });
    });
    
    describe('get[Entity]', () => {
      it('should retrieve by id', () => {
        // Test retrieval
      });
      
      it('should return null for non-existent id', () => {
        // Test missing
      });
    });
  });
  
  describe('Business Logic', () => {
    it('should calculate [calculation] correctly', () => {
      // Test calculations
    });
  });
});
```

## Test File Location

```
src/
  __tests__/
    [feature].test.ts        # Feature tests
    [entity].storage.test.ts # Data layer tests
  components/
    __tests__/
      [Component].test.tsx   # Component tests (key flows only)
```

## Writing Good Tests

### Test Names
✅ "should create a project with name, client, and budget"
❌ "test create"

### Arrange-Act-Assert
```typescript
it('should calculate budget remaining correctly', () => {
  // Arrange
  const project = { budget: 10000, spent: 3500 };
  
  // Act
  const remaining = calculateRemaining(project);
  
  // Assert
  expect(remaining).toBe(6500);
});
```

### Edge Cases
Always test:
- Empty inputs
- Missing fields
- Invalid data types
- Boundary conditions (0, max, negative)
- Duplicate entries

## Proof Required

### Before Implementation
```bash
npm test 2>&1
```
**Expected:** Tests FAIL (no implementation exists)

### After Implementation
```bash
npm test 2>&1
```
**Expected:** All tests PASS

## What NOT to Test in Phase 4

- Visual appearance (can't automate "looks good")
- Layout and spacing (human judgment)
- Animation timing (too brittle)
- Third-party library internals

## Exit Criteria

- [ ] Test file(s) created
- [ ] Tests cover data layer CRUD operations
- [ ] Tests cover business logic calculations
- [ ] Key user flows have E2E coverage
- [ ] All tests pass
- [ ] Ready for Phase 5 verification
