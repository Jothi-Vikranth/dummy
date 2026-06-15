# Inline Method

*Composing Methods · refactoring.guru/inline-method*

**Problem** — A method's body is more obvious than the method itself — often a method that merely delegates, adding a useless layer of indirection.

**Solution** — Replace calls to the method with the method's content and delete the method.

**Why**
- Removes unneeded methods that become confusing and tangled.
- Cleans up short delegation methods accumulated over time.
- Drops methods that have outlived their original purpose.

**How to**
1. Verify the method is not redefined in subclasses; if it is, avoid this refactoring.
2. Find all calls and substitute them with the method's actual content.
3. Remove the now-unnecessary method.

**Payoff** — Simpler code with fewer methods and less indirection.

**Watch out** — Do not inline a method that is overridden in subclasses; it would break polymorphic behavior.
