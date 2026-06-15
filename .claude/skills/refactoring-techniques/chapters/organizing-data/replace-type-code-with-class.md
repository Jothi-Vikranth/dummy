# Replace Type Code with Class

*Organizing Data · refactoring.guru/replace-type-code-with-class*

**Problem** — A class has a field holding type code (numbers or strings representing allowed values), with no type safety or validation.

**Solution** — Create a new class and use its objects in place of the type code values.

**Why**
- Lack of type checking allows invalid values and runtime errors.
- Encoding complex concepts as simple values reduces clarity.
- Setters typically don't validate incoming values.
- Type hints are impossible with primitives.

**How to**
1. Create a new class matching the type code's purpose.
2. Move the coded field into it as private with a getter; set values only via constructor.
3. Add static methods in the type class for each coded value.
4. Change the original field's type to the new class; update constructor and setter.
5. Replace all type-code constant references with static method calls.
6. Remove the coded constants from the original class.

**Payoff**
- Turns primitive value sets into full-fledged classes with OOP benefits.
- Enables IDE type hinting and compile-time error detection.
- Consolidates type manipulation in a dedicated class.

**Watch out** — If type code values drive behavior via conditionals (`if`/`switch`), use **Replace Type Code with Subclasses** or **Replace Type Code with State/Strategy** instead.
