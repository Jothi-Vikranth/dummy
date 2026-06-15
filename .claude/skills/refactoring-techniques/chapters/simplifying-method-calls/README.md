# Simplifying Method Calls

These refactorings make method calls simpler and easier to understand. They tidy method signatures, clarify intent, and tighten the boundaries between objects — which in turn simplifies the interfaces classes use to interact with one another.

| Technique | What it does |
| --- | --- |
| [Add Parameter](add-parameter.md) | Pass missing data into a method via a new parameter. |
| [Remove Parameter](remove-parameter.md) | Drop a parameter the method body never uses. |
| [Rename Method](rename-method.md) | Give a method a name that communicates its purpose. |
| [Separate Query from Modifier](separate-query-from-modifier.md) | Split a method that both returns a value and changes state. |
| [Parameterize Method](parameterize-method.md) | Merge near-duplicate methods into one that takes a value parameter. |
| [Introduce Parameter Object](introduce-parameter-object.md) | Replace a recurring group of parameters with one object. |
| [Preserve Whole Object](preserve-whole-object.md) | Pass the whole object instead of values extracted from it. |
| [Remove Setting Method](remove-setting-method.md) | Drop a setter so a field stays immutable after construction. |
| [Replace Parameter with Explicit Methods](replace-parameter-with-explicit-methods.md) | Turn parameter-driven branches into distinct named methods. |
| [Replace Parameter with Method Call](replace-parameter-with-method-call.md) | Let the method fetch a value itself instead of receiving it. |
| [Hide Method](hide-method.md) | Tighten a method's visibility to private or protected. |
| [Replace Constructor with Factory Method](replace-constructor-with-factory-method.md) | Swap a complex constructor for a flexible factory method. |
| [Replace Error Code with Exception](replace-error-code-with-exception.md) | Signal failures with exceptions instead of special return values. |
| [Replace Exception with Test](replace-exception-with-test.md) | Guard predictable edge cases with a conditional, not an exception. |
