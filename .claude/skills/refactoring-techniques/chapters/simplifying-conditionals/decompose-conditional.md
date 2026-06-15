# Decompose Conditional

*Simplifying Conditional Expressions · refactoring.guru/decompose-conditional*

**Problem** — You have a complex conditional (`if-then-else` or `switch`) whose length reduces comprehension.

**Solution** — Decompose the complicated parts — the condition, the `then`, and the `else` — into separate, clearly named methods.

**Why**
- Complex conditionals obscure what each block does
- Conditions mixed with implementation create cognitive overload
- Short, well-named expressions sharply improve readability

**How to**
1. Extract the conditional expression into its own method via **Extract Method**.
2. Repeat the extraction for the `then` block.
3. Repeat the extraction for the `else` block.

**Payoff** — Descriptive method names replace complex logic; easier maintenance; worthwhile even for short conditionals.
