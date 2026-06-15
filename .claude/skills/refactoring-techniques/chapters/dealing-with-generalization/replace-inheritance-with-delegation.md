# Replace Inheritance with Delegation

*Dealing with Generalization · refactoring.guru/replace-inheritance-with-delegation*

**Problem** — A subclass uses only a portion of its superclass's methods (or it's not possible to inherit the superclass's data).

**Solution** — Create a field holding a superclass object, delegate methods to it, and remove the inheritance.

**Why**
- Inheritance for code reuse alone violates the Liskov substitution principle.
- A subclass using only part of the superclass risks unintended calls to irrelevant inherited methods.

**How to**
1. Create a field in the subclass to hold the superclass object; initially assign the current object.
2. Change subclass methods to use the field object instead of `this`.
3. Create delegating methods for the inherited superclass methods called by clients.
4. Remove the inheritance declaration from the subclass.
5. Update the field initialization to create a new object.

**Payoff**
- The class no longer carries unneeded inherited methods.
- Different implementations can be swapped into the delegate field — effectively the Strategy pattern.

**Watch out** — You have to write many simple delegating methods.
