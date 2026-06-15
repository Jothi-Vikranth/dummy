# Consolidate Duplicate Conditional Fragments

*Simplifying Conditional Expressions · refactoring.guru/consolidate-duplicate-conditional-fragments*

**Problem** — Identical code is found in all branches of a conditional, usually accumulated through evolution and team development.

**Solution** — Move the duplicated code outside of the conditional.

**Why**
- Duplication across branches is often unintentional
- Identical logic in multiple places raises the maintenance burden

**How to**
1. If the duplicated code runs at the start of every branch, move it before the conditional.
2. If it runs at the end of every branch, move it after the conditional.
3. For randomly positioned duplicates, relocate to the start or end while preserving behavior.
4. For longer duplicate segments, consider **Extract Method**.

**Payoff** — Deduplicates code; clearer conditional logic; a single source of truth for shared operations.
