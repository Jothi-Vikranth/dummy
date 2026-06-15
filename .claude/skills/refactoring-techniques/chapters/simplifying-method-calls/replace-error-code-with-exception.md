# Replace Error Code with Exception

*Simplifying Method Calls · refactoring.guru/replace-error-code-with-exception*

**Problem** — A method returns a special value to signal an error instead of using proper error handling.

**Solution** — Throw an exception instead, handled through try/catch blocks.

**Why**
- Error codes require pervasive conditional checking in calling code.
- Exception classes can encapsulate error-handling logic.
- Constructors can't return error codes.

**How to**
1. Find all calls that check for the error code; wrap them in try/catch.
2. Replace the error-code returns inside the method with exception throws.
3. Update method signatures to document the thrown exceptions (e.g. `@throws`).

**Payoff** — Eliminates error-checking conditionals; lets exception classes implement custom handling; enables error signaling in constructors.

**Watch out** — Exception handlers can become goto-like. Don't use exceptions for normal control flow — reserve them for genuine errors. (See **Replace Exception with Test**.)
