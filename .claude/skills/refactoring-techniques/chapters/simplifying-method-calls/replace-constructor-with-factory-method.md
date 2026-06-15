# Replace Constructor with Factory Method

*Simplifying Method Calls · refactoring.guru/replace-constructor-with-factory-method*

**Problem** — A constructor does complex work beyond simple field assignment, making object creation inflexible.

**Solution** — Create a factory method and use it to replace direct constructor calls.

**Why**
- Can return different subclass instances based on parameters (supports Type Code refactorings).
- Supports **Change Value to Reference**.
- Allows descriptive names that describe the creation behavior.
- Can return cached/existing objects instead of always creating new ones.

**How to**
1. Create a static factory method that calls the current constructor.
2. Replace all constructor calls with calls to the factory method.
3. Make the constructor private.
4. Move non-construction logic from the constructor into the factory method.

**Payoff** — A factory method needn't return an object of its own class; enables descriptive naming (e.g. `Troops::GetCrew(myTank)`); can return pre-existing objects; decouples clients from implementation details.
