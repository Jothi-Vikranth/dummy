# Replace Temp with Query

*Composing Methods · refactoring.guru/replace-temp-with-query*

**Problem** — You place the result of an expression in a local variable for later use in your code.

**Solution** — Extract the expression into a separate method and call that method instead of using the temporary variable.

**Why**
- Lays the groundwork for applying **Extract Method** to long functions.
- The same expression may exist in multiple methods, justifying a shared method.
- Replaces cryptic expressions with meaningful method names; reduces duplication.

**How to**
1. Ensure the variable is assigned exactly once in the method; use **Split Temporary Variable** if not.
2. Apply **Extract Method** to move the expression into a method that only returns a value without changing object state (use Separate Query from Modifier if it does).
3. Replace all references to the variable with calls to the new method.

**Payoff** — Easier to understand `getTax()` than `orderPrice() * 0.2`; enables reuse across methods.

**Watch out** — Slight overhead from the method call (modern compilers minimize this). If the expression is genuinely time-consuming, consider caching the result instead.
