# Remove Control Flag

*Simplifying Conditional Expressions · refactoring.guru/remove-control-flag*

**Problem** — A boolean variable acts as a control flag governing multiple boolean expressions.

**Solution** — Replace the flag with `break`, `continue`, and `return` statements.

**Why**
- Modern languages no longer require single entry/exit conventions
- Control-flow operators are now standard for managing loops and functions
- Less verbose, more readable

**How to**
1. Find the assignment to the control flag that triggers loop or iteration exit.
2. Replace it with `break` (exit loop), `continue` (exit iteration), or `return` (exit function).
3. Remove the remaining code and checks tied to the control flag.

**Payoff** — Control-flag code is far more ponderous than control-flow operators; the result is cleaner, more straightforward logic.
