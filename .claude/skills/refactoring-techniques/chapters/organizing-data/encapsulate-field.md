# Encapsulate Field

*Organizing Data · refactoring.guru/encapsulate-field*

**Problem** — You have a public field, exposing internal data and violating encapsulation.

**Solution** — Make the field private and provide getter/setter access methods.

**Why**
- Encapsulation is a foundational OOP principle protecting data from uncontrolled modification.
- Keeps data and related behavior together.
- Allows complex logic during field access.

**How to**
1. Create getter and setter methods for the field.
2. Replace all direct field access with calls to those methods.
3. Change the field's visibility to private.

**Payoff**
- Easier maintenance when data and behavior are colocated.
- Ability to add access-related logic in the accessors.

**Watch out** — In rare performance-critical cases (e.g. graphics editors with many coordinate objects) direct field access may be necessary; Java's `Point` keeps public fields for efficiency.
