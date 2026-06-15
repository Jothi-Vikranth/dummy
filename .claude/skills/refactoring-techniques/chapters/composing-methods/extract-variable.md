# Extract Variable

*Composing Methods · refactoring.guru/extract-variable*

**Problem** — You have an expression that is hard to understand.

**Solution** — Place the result of the expression (or parts of it) in separate, self-explanatory variables.

**Why**
- Breaks complex expressions into understandable intermediate parts.
- Simplifies conditions in `if()` operators and ternary expressions.
- Tames long arithmetic and multipart lines.
- A natural first step toward **Extract Method**.

**How to**
1. Insert a new line before the expression and declare a variable.
2. Assign part of the complex expression to it.
3. Replace that part of the expression with the new variable.
4. Repeat for the remaining complex parts.

**Payoff** — More readable, self-documenting code (e.g. `customerTaxValue`); fewer lengthy comments needed.

**Watch out** — Adds more variables; can hurt performance when extraction defeats short-circuit evaluation (both methods always get called) or when extracted conditions hold heavyweight operations.
