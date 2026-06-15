# Change Reference to Value

*Organizing Data · refactoring.guru/change-reference-to-value*

**Problem** — You have a reference object that is too small and changes too rarely to justify managing its life cycle.

**Solution** — Convert the reference object into a value object, eliminating the lifecycle-management overhead.

**Why**
- References require requesting objects from storage.
- In-memory references are inconvenient to work with.
- References are especially challenging in distributed and parallel systems.

**How to**
1. Make the object immutable: remove setters and assign data only in the constructor.
2. Create a comparison method to compare two values.
3. Check whether you can delete the factory method and make the constructor public.

**Payoff** — Objects become immutable (the same query always returns the same value); values are far easier to implement than managed references.

**Watch out** — If the value later needs to be mutable, every instance representing the same entity must be updated, so a reference would be preferable.
