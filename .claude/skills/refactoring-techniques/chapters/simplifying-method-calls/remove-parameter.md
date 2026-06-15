# Remove Parameter

*Simplifying Method Calls · refactoring.guru/remove-parameter*

**Problem** — A parameter is in the method signature but never used in the body.

**Solution** — Delete the unused parameter and update all call sites.

**Why**
- Unused parameters force readers to understand irrelevant information.
- Every parameter is extra code that has to be run.
- Parameters added "with an eye to the future" often stay unnecessary.

**How to**
1. Check whether the method overrides or is overridden; if the parameter is used elsewhere in the hierarchy, skip this refactoring.
2. Create a new method without the parameter; replace the old body with a call to the new one.
3. Update all references to call the new method.
4. Delete the old method (or mark it deprecated if it's part of a public interface).

**Payoff** — Methods carry only the parameters they truly need; less complexity.

**Watch out** — Keep the parameter if it's used in a superclass or subclass implementation.
