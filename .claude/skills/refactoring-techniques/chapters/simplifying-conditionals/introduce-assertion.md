# Introduce Assertion

*Simplifying Conditional Expressions · refactoring.guru/introduce-assertion*

**Problem** — For a portion of code to work, certain conditions must be true, but the code relies on implicit assumptions that are not evident to other developers.

**Solution** — Replace these assumptions with explicit assertion checks that document and validate the required conditions before execution proceeds.

**Why**
- Makes implicit assumptions obvious and acts as live documentation
- Comments describing required conditions flag where assertions belong
- Catches violations early, before data corruption or fatal consequences

**How to**
1. Identify code sections with assumed conditions (often marked by comments).
2. Add an assertion statement for each such condition.
3. Ensure the assertions do not change normal program behavior.
4. Use assertions only for conditions necessary for correct functioning — avoid overuse.
5. Remove an assertion if the code works normally without it.

**Payoff** — Stops execution before bad assumptions corrupt data; reveals gaps in the test suite; documents preconditions for maintainers.

**Watch out** — Sometimes an exception fits better than an assertion: assertions suit unreachable error conditions, while recoverable user- or system-caused failures should be handled with exceptions.
