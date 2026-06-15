# Replace Conditional with Polymorphism

*Simplifying Conditional Expressions · refactoring.guru/replace-conditional-with-polymorphism*

**Problem** — A conditional performs different actions based on object type or properties, forcing changes across multiple locations when new types are added.

**Solution** — Create subclasses matching the conditional's branches; move each branch's code into a shared overridden method, then replace the conditional with a polymorphic call.

**Why**
- Eliminates duplicate code across similar conditionals
- Avoids scattered conditional logic when adding behaviors
- Aligns with the Tell-Don't-Ask principle
- Adding a variant becomes adding a subclass (Open/Closed Principle)

**How to**
1. If the conditional is tangled with other logic, extract it into its own method.
2. For each subclass in the hierarchy, override that method.
3. Copy the relevant branch's code into each subclass implementation.
4. Remove each branch from the original conditional as you implement it.
5. Once the conditional is empty, delete it and declare the method abstract.

**Payoff** — Adheres to Tell-Don't-Ask; removes duplicate conditional code; new variants need only a new subclass without touching existing code.
