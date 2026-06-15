# Add Parameter

*Simplifying Method Calls · refactoring.guru/add-parameter*

**Problem** — A method lacks sufficient data to perform its required actions.

**Solution** — Add a new parameter to pass the necessary data into the method.

**Why**
- A change to a method now requires information that wasn't previously available to it.

**How to**
1. Check whether the method exists in superclasses or subclasses; if so, repeat these steps there too.
2. Create a new method copying the old one but with the new parameter; replace the old method's body with a call to the new one.
3. Update all references to call the new method.
4. Delete the old method (or mark it deprecated if it's part of a public interface).

**Payoff** — Parameters are well suited to occasional or frequently changing data that isn't worth storing as object fields.

**Watch out** — Parameter lists can grow into a Long Parameter List smell. A need for a new parameter may signal the class lacks the data it should hold; moving data into the main class can be the better move.
