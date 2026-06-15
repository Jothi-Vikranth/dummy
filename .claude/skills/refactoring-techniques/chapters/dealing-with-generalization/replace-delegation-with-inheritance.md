# Replace Delegation with Inheritance

*Dealing with Generalization · refactoring.guru/replace-delegation-with-inheritance*

**Problem** — A class contains many simple methods that delegate to all the methods of another class.

**Solution** — Make the class inherit from the delegate, eliminating the delegating methods.

**Why**
- Delegation is more flexible but loses its benefit when delegating to *all* public methods of a single class.
- Removes the need to write a new delegating method for each new delegate method.

**How to**
1. Make the class a subclass of the delegate class.
2. Place the current object in the field that referenced the delegate.
3. Delete the delegating methods one by one; use **Rename Method** where names differ.
4. Replace references to the delegate field with references to the current object.
5. Remove the delegate field.

**Payoff**
- Reduces code length — the delegating methods are no longer necessary.

**Watch out** — Don't use it if the class delegates to only a portion of the delegate's public methods (violates Liskov substitution); only applicable when the class has no existing parent.
