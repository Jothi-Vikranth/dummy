# Hide Delegate

*Moving Features between Objects · refactoring.guru/hide-delegate*

**Problem** — A client gets object B from object A and then calls a method on B, coupling the client to B's structure and to A's relationship with B.

**Solution** — Add a method on A that delegates the call to B, so the client talks only to A and need not know B exists.

**Why**
- Call chains expose clients to internal object relationships.
- Changes to those relationships ripple through all client code.
- Reduces coupling between classes.

**How to**
1. For each delegate-class method the client calls, create a forwarding method on the server class.
2. Change client code to call the server-class methods instead.
3. Remove the accessor that exposed the delegate if clients no longer need direct access.

**Payoff**
- Hides delegation from the client.
- Clients know less about object relationships.
- Easier to modify the program.

**Watch out** — Too many forwarding methods turn the server class into a Middle Man; correct with **Remove Middle Man**.
