# Pull Up Field

*Dealing with Generalization · refactoring.guru/pull-up-field*

**Problem** — Two classes have the same field.

**Solution** — Remove the field from the subclasses and move it to the superclass.

**Why**
- Subclasses developed separately end up with identical fields.

**How to**
1. Confirm the fields serve identical purposes across subclasses.
2. Standardize field names and update all references if they differ.
3. Create the field in the superclass (use `protected` if originally private).
4. Remove the fields from all subclasses.
5. Consider **Self Encapsulate Field** to hide the new field behind accessors.

**Payoff**
- Eliminates duplicate fields in subclasses.
- Facilitates moving duplicate methods up via **Pull Up Method**.
