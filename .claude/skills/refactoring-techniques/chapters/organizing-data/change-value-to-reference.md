# Change Value to Reference

*Organizing Data · refactoring.guru/change-value-to-reference*

**Problem** — You have many identical instances of a single class that should be replaced with a single shared object.

**Solution** — Convert the identical objects into one reference object that can be shared across the program.

**Why**
- Objects should be classified as values or references based on their real-world correspondence.
- A simple value carrying changeable data passed around repeatedly is better as a reference.
- Enables centralized management of entity data.

**How to**
1. Use **Replace Constructor with Factory Method** on the class generating references.
2. Designate an object responsible for access to references (storage or static dictionary).
3. Decide whether references are created upfront or dynamically on demand.
4. Change the factory method to return existing references; consider renaming it to clarify this behavior.

**Payoff** — An object holds all current information about an entity, and changes propagate everywhere automatically.

**Watch out** — References are significantly harder to implement than value objects.
