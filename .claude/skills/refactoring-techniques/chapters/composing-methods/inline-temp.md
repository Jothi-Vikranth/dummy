# Inline Temp

*Composing Methods · refactoring.guru/inline-temp*

**Problem** — You have a temporary variable that is assigned the result of a simple expression and nothing more.

**Solution** — Replace the references to the variable with the expression itself, eliminating the unnecessary intermediate.

**Why**
- Usually done as part of **Replace Temp with Query** or **Extract Method**.
- Prepares code for larger refactoring operations.

**How to**
1. Find all places that use the variable and substitute the assigned expression.
2. Remove the variable's declaration and assignment line.

**Payoff** — Marginal readability gain when the variable just holds a method result; simpler structure.

**Watch out** — Temporaries sometimes cache expensive operations used repeatedly; removing them may harm performance. Confirm efficiency first.
