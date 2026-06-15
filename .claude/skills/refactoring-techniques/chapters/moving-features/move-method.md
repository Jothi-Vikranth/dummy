# Move Method

*Moving Features between Objects · refactoring.guru/move-method*

**Problem** — A method is used more by another class than by the class it lives in.

**Solution** — Create a new method in the class that uses it most and move the body there; turn the old method into a delegate or remove it entirely.

**Why**
- Puts methods next to the data they primarily use, raising cohesion.
- Reduces inter-class dependencies and coupling.

**How to**
1. Examine everything the method uses (fields, other methods); consider moving co-dependent features alongside it.
2. Declare the method in the recipient class, possibly under a better name.
3. Set up a way to reference the recipient object, then make the original method delegate to the new one.
4. Delete the original method if possible, redirecting all callers to the new location.

**Payoff**
- Better-aligned class responsibilities and organization.
- Lower coupling between classes.
- Clearer dependencies, easier maintenance.
