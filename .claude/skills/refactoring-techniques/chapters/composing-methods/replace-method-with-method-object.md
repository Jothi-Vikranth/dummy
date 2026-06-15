# Replace Method with Method Object

*Composing Methods · refactoring.guru/replace-method-with-method-object*

**Problem** — You have a long method whose local variables are so intertwined that you cannot apply **Extract Method**.

**Solution** — Transform the method into a separate class so the local variables become fields, then split the method into several smaller methods within that class.

**Why**
- Prevents methods from becoming excessively large.
- Avoids polluting the original class with utility methods.
- Isolates tangled local-variable dependencies at the class level.

**How to**
1. Create a new class named after the method's purpose.
2. Add a private field holding a reference to the original class instance.
3. Create a private field for each local variable.
4. Build a constructor accepting all the local-variable values.
5. Declare the main method and copy the original logic, replacing variables with fields.
6. Replace the original method body with a call to the new class's main method.

**Payoff** — Isolates the long method in its own class; allows splitting it into submethods; prevents method bloat in the original class.

**Watch out** — Increases overall program complexity by adding another class.
