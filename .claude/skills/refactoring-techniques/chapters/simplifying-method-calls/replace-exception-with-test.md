# Replace Exception with Test

*Simplifying Method Calls · refactoring.guru/replace-exception-with-test*

**Problem** — Exceptions are used to handle predictable edge cases that a simple conditional could catch.

**Solution** — Replace the exception with a condition test performed before execution.

**Why**
- Exceptions should address genuine errors, not flow control.
- A simple test is clearer when you can prevent the problem altogether.

**How to**
1. Add a conditional for the edge case before the try/catch block.
2. Move the code from the catch section into this conditional.
3. Leave the exception-throwing code in catch, then run tests.
4. Remove the try/catch if no exceptions occur during testing.

**Payoff** — Simpler, more obvious code than exception constructs; better performance (exceptions are expensive); clearer intent — conditions signal predictable scenarios.
