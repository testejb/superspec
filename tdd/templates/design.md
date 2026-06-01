# Design: {{change_name}}

## Overview

<!-- High-level design summary -->

## Architecture

### Components

| Component | Responsibility | Public Interface |
|-----------|---------------|------------------|
| | | |

## Interface Design for Testability

### Public Interfaces

```typescript
// Define interfaces that are testable through public APIs
```

### Testability Guidelines

1. **Accept dependencies, don't create them**
   ```typescript
   // Testable
   function processOrder(order, paymentGateway) {}
   
   // Hard to test (creates internal dependency)
   function processOrder(order) {
     const gateway = new StripeGateway();
   }
   ```

2. **Return results, don't produce side effects**
   ```typescript
   // Testable
   function calculateDiscount(cart): Discount {}
   
   // Hard to test (side effect)
   function applyDiscount(cart): void {
     cart.total -= discount;
   }
   ```

3. **Small surface area**
   - Fewer methods = fewer tests needed
   - Fewer parameters = simpler test setup

## Data Flow

<!-- How data flows through the system, where to test -->

## Test Mocking Strategy

| External Dependency | How to Mock |
|--------------------|-------------|
| Database | In-memory or test container |
| External API | Mock/fake implementation |
| File System | In-memory or temp directory |

## Implementation Notes

<!-- Specific implementation considerations -->