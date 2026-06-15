# Extract Interface

*Dealing with Generalization · refactoring.guru/extract-interface*

**Problem** — Multiple clients use the same part of a class's interface, or part of the interface is the same in two classes.

**Solution** — Move that identical portion into its own interface.

**Why**
- Interfaces clarify when classes take on specific roles in different contexts.
- Useful for describing the operations a class performs on servers, especially when multiple server types may be supported.

**How to**
1. Create an empty interface.
2. Declare the common operations in the interface.
3. Declare the relevant classes as implementing the interface.
4. Update type declarations in client code to use the new interface.

**Payoff**
- Isolates common interfaces without requiring shared code.
- Explicitly indicates the roles a class plays in different scenarios.

**Watch out** — Extracting an interface alone won't fix duplicate code; pair with **Extract Class** or **Extract Superclass** when duplication exists.
