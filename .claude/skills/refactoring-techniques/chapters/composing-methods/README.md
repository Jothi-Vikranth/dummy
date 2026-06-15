# Composing Methods

This family of refactorings streamlines methods, removes code duplication, and paves the way for future improvements. The techniques fall into two groups: extracting and inlining code (pulling fragments into well-named methods or collapsing pointless indirection back inline) and taming local variables (replacing, splitting, and de-tangling temporaries so each holds exactly one thing). Cleaner methods and clearer variables make every later refactoring easier.

| Technique | What it does |
| --- | --- |
| [Extract Method](extract-method.md) | Group a code fragment into a new, well-named method and call it. |
| [Inline Method](inline-method.md) | Replace a needless delegating method's calls with its body and delete it. |
| [Extract Variable](extract-variable.md) | Put a hard-to-read expression into self-explanatory intermediate variables. |
| [Inline Temp](inline-temp.md) | Replace a temp holding a simple expression with the expression itself. |
| [Replace Temp with Query](replace-temp-with-query.md) | Extract a temp's expression into a method and call it instead. |
| [Split Temporary Variable](split-temporary-variable.md) | Give each distinct value its own single-purpose variable. |
| [Remove Assignments to Parameters](remove-assignments-to-parameters.md) | Use a local variable instead of reassigning a parameter. |
| [Replace Method with Method Object](replace-method-with-method-object.md) | Turn a tangled long method into a class so locals become fields. |
| [Substitute Algorithm](substitute-algorithm.md) | Replace a method's algorithm body with a clearer or better one. |
