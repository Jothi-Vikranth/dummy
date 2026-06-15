# Self Encapsulate Field

*Organizing Data · refactoring.guru/self-encapsulate-field*

**Problem** — Code directly accesses a class's own private fields, limiting flexibility and control over access.

**Solution** — Create a getter and setter for the field and use only them, even inside the class.

**Why**
- Enables lazy initialization and validation of field values.
- Allows getters/setters to be redefined in subclasses.
- Permits complex operations when data is set or retrieved.
- Supports read-only fields by providing a getter without a setter.

**How to**
1. Create a getter (and optional setter) with `protected` or `public` access.
2. Replace all direct field accesses inside the class with getter/setter calls.

**Payoff** — Indirect field access is far more flexible than direct access; supports validation, polymorphic overrides, and immutability.

**Watch out** — Direct field access looks simpler and more straightforward, at the cost of flexibility.
