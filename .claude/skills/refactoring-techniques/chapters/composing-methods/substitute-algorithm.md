# Substitute Algorithm

*Composing Methods · refactoring.guru/substitute-algorithm*

**Problem** — You need to replace an existing algorithm with a new one.

**Solution** — Replace the body of the method that implements the algorithm with a new algorithm.

**Why**
- Gradual refactoring is not always practical; starting fresh can be more efficient, especially when you find a simpler or superior algorithm.
- The algorithm may now exist in a well-known library or framework, making an independent implementation needless maintenance burden.
- Significant requirement changes may render the existing algorithm unsalvageable.

**How to**
1. Simplify the existing algorithm as much as possible, moving non-essential code to other methods via **Extract Method** to minimize complexity.
2. Develop the new algorithm in a separate method, then replace the old implementation and run comprehensive tests.
3. If results diverge, revert and compare outputs carefully — discrepancies usually stem from the new implementation rather than old errors.
4. Delete the old algorithm permanently once all tests pass.

**Payoff** — Eliminates duplicate code and long methods; cleaner, more maintainable code; leverages improved or standardized algorithms.
