# Encapsulate Collection

*Organizing Data · refactoring.guru/encapsulate-collection*

**Problem** — A class has a collection field exposed via simple getter and setter, revealing internal structure and allowing uncontrolled modification.

**Solution** — Return the collection as read-only from the getter and provide dedicated add/remove methods.

**Why**
- Prevents clients from changing collection contents without the owner's knowledge.
- Hides internal data-structure details from clients.
- Lets the owner control element addition and deletion.
- Reduces coupling between owner and clients.

**How to**
1. Create add and remove methods that accept elements as parameters.
2. Initialize the field to an empty collection if not done in the constructor.
3. Replace setter calls with add/remove operations, or rename the setter to `replace`.
4. Replace getter-based modifications with the new add/remove methods.
5. Change the getter to return a read-only representation (e.g. a copy).
6. Review client code for logic that belongs inside the collection class.

**Payoff**
- The collection stays encapsulated; the getter returns a copy, preventing accidental modification.
- More convenient methods than raw arrays of primitives.
- Restricts unwanted standard collection methods when using non-primitive containers.
