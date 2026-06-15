# Split Temporary Variable

*Composing Methods · refactoring.guru/split-temporary-variable*

**Problem** — You have a local variable used to store various intermediate values inside a method (except loop/cycle variables).

**Solution** — Use different variables for different values. Each variable should be responsible for only one particular thing.

**Why**
- Reusing a variable for unrelated purposes creates maintenance problems as code changes.
- Meaningful names beat generic ones like `k` or `temp`.
- Supports subsequent **Extract Method** refactoring.

**How to**
1. Find the first assignment to the variable and rename it to reflect the assigned value.
2. Replace the old name with the new one wherever that value is used.
3. Repeat for each subsequent assignment of a different value.

**Payoff** — Each component is responsible for one task (better maintainability); self-explanatory names; eases future **Extract Method**.
