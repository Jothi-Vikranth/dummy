# Introduce Foreign Method

*Moving Features between Objects · refactoring.guru/introduce-foreign-method*

**Problem** — A utility class is missing a method you need, and you can't modify it (e.g., it's a third-party library).

**Solution** — Add the method to a client class and pass an instance of the utility class to it as an argument.

**Why**
- Naming the operation makes data-manipulation code clearer.
- Removes duplication when the same logic recurs in several places.
- Gives the method full access to the utility object's data.

**How to**
1. Create a new method in the client class.
2. Add a parameter that accepts the utility-class object (omit if obtainable from the client).
3. Extract the relevant code fragment into this method.
4. Add a "Foreign method" comment noting where it ideally belongs.

**Payoff**
- Removes duplicated fragments.
- Centralizes related logic.

**Watch out** — Method placement may confuse future maintainers; if such foreign methods accumulate, switch to **Introduce Local Extension**.
