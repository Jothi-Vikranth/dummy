# Replace Data Value with Object

*Organizing Data · refactoring.guru/replace-data-value-with-object*

**Problem** — A class has a data field that has grown its own behavior and associated data beyond a simple primitive.

**Solution** — Create a new class, move the field and its behavior into it, and store an instance of that class in the original class.

**Why**
- Eliminates duplicate code when the field-plus-behavior combination recurs across classes.
- Handles primitive fields that have outgrown their original simplicity.
- Related to **Extract Class** but triggered by field maturation rather than splitting class responsibility.

**How to**
1. Create a new class with the field, a getter, and a constructor taking the simple value (no setter).
2. Change the original class's field to the new class type.
3. Update the original getter to call the new object's getter.
4. Modify the original setter to create new value objects as needed.

**Payoff** — Improves cohesion by grouping related data and behavior together.

**Watch out** — Consider following with **Change Value to Reference**; best for real-world entities (users, orders) rather than value types (dates, money).
