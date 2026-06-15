# Remove Middle Man

*Moving Features between Objects · refactoring.guru/remove-middle-man*

**Problem** — A class has so many methods that merely forward calls to another object that it adds complexity without value.

**Solution** — Delete the delegating methods and have clients call the end object directly.

**Why**
- The server class provides no real functionality and just adds indirection.
- Every new delegate feature forces another delegating method — tedious when the delegate changes often.

**How to**
1. Add a getter on the server class that exposes the delegate object.
2. Replace each delegating-method call with a direct call on the delegate.

**Payoff**
- Removes pointless indirection (treats the Middle Man smell).

**Watch out** — This is the inverse of **Hide Delegate**; balance the two against how much you want to hide the delegate.
