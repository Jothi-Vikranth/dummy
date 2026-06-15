# Replace Type Code with Subclasses

*Organizing Data · refactoring.guru/replace-type-code-with-subclasses*

**Problem** — You have coded type values that directly affect program behavior through conditional logic.

**Solution** — Create a subclass per type code value, move behavior into the subclasses, and replace conditionals with polymorphism.

**Why**
- Eliminates bulky `switch` statements (better SRP adherence and readability).
- Adding a new type value means only adding a subclass (Open/Closed Principle).
- Subclasses enable language-level type hints that primitives cannot.

**How to**
1. Use **Self Encapsulate Field** to create a getter for the type code field.
2. Make the superclass constructor private and add a static factory method that instantiates the right subclass from the type code.
3. Create a subclass for each type code value, each overriding the getter to return its value.
4. Remove the type code field from the superclass and make its getter abstract.
5. Move fields and methods into the subclasses via **Push Down Field** and **Push Down Method**.
6. Apply **Replace Conditional with Polymorphism** to remove the type-code conditionals.

**Payoff**
- Cleaner, more maintainable code with fewer conditionals.
- Adheres to SOLID (Single Responsibility, Open/Closed).
- Enables proper type safety and compile-time checking.

**Watch out** — Can't use if a class hierarchy already exists (no dual inheritance) or if type codes change after creation; use **Replace Type Code with State/Strategy** instead.
