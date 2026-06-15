# Organizing Data

These refactorings make data handling cleaner and safer: replacing bare primitives and arrays with rich classes that carry their own behavior, enforcing encapsulation around fields and collections, and untangling the associations between classes. The goal is to put data where it belongs and control how it is accessed and changed.

| Technique | What it does |
| --- | --- |
| [Change Value to Reference](change-value-to-reference.md) | Replace many identical value instances with one shared reference object. |
| [Change Reference to Value](change-reference-to-value.md) | Turn a small, rarely-changing reference into an immutable value object. |
| [Duplicate Observed Data](duplicate-observed-data.md) | Move domain data out of GUI classes and sync via the Observer pattern. |
| [Self Encapsulate Field](self-encapsulate-field.md) | Access a class's own fields through getters/setters instead of directly. |
| [Replace Data Value with Object](replace-data-value-with-object.md) | Promote a primitive field that has grown behavior into its own class. |
| [Replace Array with Object](replace-array-with-object.md) | Swap an array of mixed data for an object with named fields. |
| [Change Unidirectional Association to Bidirectional](change-unidirectional-association-to-bidirectional.md) | Add a reverse link when both classes need each other's features. |
| [Change Bidirectional Association to Unidirectional](change-bidirectional-association-to-unidirectional.md) | Drop an association direction once one class no longer uses the other. |
| [Encapsulate Field](encapsulate-field.md) | Make a public field private and expose it via accessor methods. |
| [Encapsulate Collection](encapsulate-collection.md) | Return collections read-only and mutate them only via add/remove methods. |
| [Replace Magic Number with Symbolic Constant](replace-magic-number-with-symbolic-constant.md) | Give an unexplained numeric literal a named, meaningful constant. |
| [Replace Type Code with Class](replace-type-code-with-class.md) | Replace a primitive type code with a dedicated type-safe class. |
| [Replace Type Code with Subclasses](replace-type-code-with-subclasses.md) | Turn behavior-driving type codes into subclasses with polymorphism. |
| [Replace Type Code with State/Strategy](replace-type-code-with-state-strategy.md) | Use a swappable state object when type codes change at runtime. |
| [Replace Subclass with Fields](replace-subclass-with-fields.md) | Collapse subclasses that only return constants into parent fields. |
