# Simplifying Conditional Expressions

Conditional logic tends to accumulate branches and special cases over time, growing into tangled blocks that are hard to follow. These refactorings make branching logic readable and direct — by consolidating, decomposing, flattening, and replacing conditionals so the normal flow and the edge cases are both obvious at a glance.

| Technique | What it does |
| --- | --- |
| [Consolidate Conditional Expression](consolidate-conditional-expression.md) | Merge conditionals that share a result into one named expression. |
| [Consolidate Duplicate Conditional Fragments](consolidate-duplicate-conditional-fragments.md) | Move code repeated in every branch outside the conditional. |
| [Decompose Conditional](decompose-conditional.md) | Extract the condition, then, and else into clearly named methods. |
| [Replace Conditional with Polymorphism](replace-conditional-with-polymorphism.md) | Swap type-based branching for overridden methods on subclasses. |
| [Remove Control Flag](remove-control-flag.md) | Replace a boolean flag with `break`, `continue`, or `return`. |
| [Replace Nested Conditional with Guard Clauses](replace-nested-conditional-with-guard-clauses.md) | Flatten nesting by returning early on special cases. |
| [Introduce Null Object](introduce-null-object.md) | Replace scattered null checks with a default-behavior subclass. |
| [Introduce Assertion](introduce-assertion.md) | Make implicit assumptions explicit and validated before execution. |
