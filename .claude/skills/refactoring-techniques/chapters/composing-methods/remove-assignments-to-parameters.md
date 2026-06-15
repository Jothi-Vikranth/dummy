# Remove Assignments to Parameters

*Composing Methods · refactoring.guru/remove-assignments-to-parameters*

**Problem** — Some value is assigned to a parameter inside the method's body, making it unclear what the parameter contains at any given time.

**Solution** — Use a local variable instead of a parameter: assign the parameter's initial value to a new local variable, then use that variable for subsequent operations.

**Why**
- Parameters passed by reference risk unintended side effects when modified.
- Multiple assignments to a parameter obscure its actual contents through the method.
- Deviates from the expectations set by documentation and caller intent.

**How to**
1. Create a local variable and assign it the initial value of the parameter.
2. In all code after that line, replace the parameter with the new local variable.

**Payoff** — Each element is responsible for only one thing, so code is easier to maintain and replace without side effects; eases extracting repetitive code into separate methods.
