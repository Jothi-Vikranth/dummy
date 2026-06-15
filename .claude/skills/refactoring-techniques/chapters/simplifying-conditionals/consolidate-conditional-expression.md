# Consolidate Conditional Expression

*Simplifying Conditional Expressions · refactoring.guru/consolidate-conditional-expression*

**Problem** — You have multiple conditionals that lead to the same result or action, with no clarity on why they are separate.

**Solution** — Consolidate all the conditionals into a single expression and extract it to a named method.

**Why**
- Eliminates duplicate control flow
- Makes clear you are doing one complex check leading to one action
- Enables extracting the logic into a self-documenting method

**How to**
1. Make sure none of the conditionals have side effects.
2. Consolidate the conditionals with `and`/`or` (nested conditions join with `and`; consecutive conditions join with `or`).
3. Apply **Extract Method** on the consolidated condition and name it to reflect its purpose.

**Payoff** — Removes duplicated conditional branches; groups related checks; opens the door to meaningful method names that explain intent.
