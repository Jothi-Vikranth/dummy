# Parameterize Method

*Simplifying Method Calls · refactoring.guru/parameterize-method*

**Problem** — Several methods perform similar actions that differ only in their internal values, numbers, or operations.

**Solution** — Merge them into one method that takes a parameter for the special value.

**Why**
- Eliminates duplicate code and its consequences.
- Avoids a new method for every variant; reuse one method with different arguments.

**How to**
1. Create a new method with a parameter, extracting the common code via **Extract Method**.
2. Replace the differing value with the parameter inside the new method.
3. Update all call sites to use the new method with the appropriate argument, then delete the old methods.

**Payoff** — Less duplication; logic centralized for easier maintenance. Eliminates the Duplicate Code smell.

**Watch out** — Taken too far it produces overly complex methods with large conditionals that may later need **Replace Parameter with Explicit Methods**.
