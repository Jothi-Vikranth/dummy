# Replace Subclass with Fields

*Organizing Data · refactoring.guru/replace-subclass-with-fields*

**Problem** — You have subclasses that differ only in methods returning constant values.

**Solution** — Replace those methods with fields in the parent class and delete the subclasses.

**Why**
- Simplifies architecture when subclasses exist only to return different constants.
- Removes "dead weight" subclasses left after functionality moved elsewhere.
- Avoids type-code issues through a streamlined design.

**How to**
1. Apply **Replace Constructor with Factory Method** to the subclasses.
2. Replace subclass constructor calls with superclass factory method calls.
3. Declare fields in the superclass to store the constant values.
4. Create a protected superclass constructor to initialize the new fields.
5. Have subclass constructors call the parent constructor with the relevant values.
6. Implement the constant methods in the parent to return the fields, then remove them from subclasses.
7. Use **Inline Method** to fold remaining subclass constructor logic into the factory method.
8. Delete the subclasses.

**Payoff** — Simplifies system architecture; subclasses are overkill when all they do is return different values.
