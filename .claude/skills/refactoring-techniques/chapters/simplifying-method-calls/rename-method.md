# Rename Method

*Simplifying Method Calls · refactoring.guru/rename-method*

**Problem** — A method's name fails to clearly communicate its purpose.

**Solution** — Choose a more descriptive name that accurately reflects what the method does.

**Why**
- Names are often poor from the start due to haste.
- Names become outdated as functionality evolves.

**How to**
1. Check whether the method exists in superclasses or subclasses; repeat these steps there too.
2. Create a new method with the better name, copy the old code into it, and replace the old body with a call to the new method.
3. Find all references to the old method and point them at the new name.
4. Delete the old method (or mark it deprecated if it's part of a public interface).

**Payoff** — Clear, action-oriented names (e.g. `createOrder()`, `renderCustomerInfo()`) improve readability; helps eliminate Comments and Alternative Classes with Different Interfaces smells.
