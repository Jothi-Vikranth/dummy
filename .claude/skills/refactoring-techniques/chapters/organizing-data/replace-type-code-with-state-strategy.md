# Replace Type Code with State/Strategy

*Organizing Data · refactoring.guru/replace-type-code-with-state-strategy*

**Problem** — You have type code affecting behavior but cannot use subclasses to eliminate it.

**Solution** — Replace the type code with a state object that is swapped when the coded field's value changes, giving different behavior without subclassing the owner.

**Why**
- Type code affects behavior but subclasses aren't viable (existing hierarchy).
- The coded value can change during the object's lifetime.
- **Replace Type Code with Class** or **Subclasses** don't apply.

**How to**
1. Use **Self Encapsulate Field** to create a getter for the type code field.
2. Create a new state/strategy class with an abstract coded-field getter.
3. Create a subclass per type code value, redefining the getter appropriately.
4. Add a static factory method in the abstract class accepting type code values.
5. Change the original class's field type to the state class and update its setter.
6. Move applicable fields and methods into the state subclasses.
7. Replace type-code conditionals with polymorphism.

**Payoff**
- Handles coded values that change at runtime via state swaps.
- New type values need only a new subclass (Open/Closed Principle).
- Cleaner behavior separation.

**Watch out** — Creates many extra classes, which may be overkill for simple type-code scenarios.
