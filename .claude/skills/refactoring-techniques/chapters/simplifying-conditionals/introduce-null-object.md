# Introduce Null Object

*Simplifying Conditional Expressions · refactoring.guru/introduce-null-object*

**Problem** — Some methods return `null` instead of real objects, leaving many `null` checks scattered through the code.

**Solution** — Create a null object subclass that supplies default behavior, removing the need for conditional null checks.

**Why**
- Dozens of `null` checks make code longer and uglier
- Reduces conditional complexity through polymorphism

**How to**
1. Create a subclass of the target class to serve as the null object.
2. Implement an `isNull()` method returning true for the null object, false for the real class.
3. Find all code returning `null` and change it to return null object instances.
4. Replace `null` comparisons with calls to `isNull()`.
5. Redefine methods in the null class to handle default behavior, eliminating conditionals via polymorphism.

**Payoff** — Removes scattered null checks; default behavior is centralized in one polymorphic type.

**Watch out** — The price of removing the conditionals is yet another new class, increasing the class count in the codebase.
