# Moving Features between Objects

These refactorings move functionality between classes, spin off new classes, fold away ones that no longer pull their weight, and control which collaborators are exposed through a class's public surface. The unifying goal is to put behavior where the data it operates on lives — keeping each class cohesive and loosely coupled.

| Technique | What it does |
| --- | --- |
| [Move Method](move-method.md) | Relocate a method to the class that uses it most. |
| [Move Field](move-field.md) | Relocate a field to the class that uses it most. |
| [Extract Class](extract-class.md) | Split one overloaded class into two single-responsibility classes. |
| [Inline Class](inline-class.md) | Fold a near-empty class's features into another and delete it. |
| [Hide Delegate](hide-delegate.md) | Add forwarding methods so clients don't reach through to a delegate. |
| [Remove Middle Man](remove-middle-man.md) | Drop pointless forwarding methods; let clients call the delegate directly. |
| [Introduce Foreign Method](introduce-foreign-method.md) | Add a needed method on a client when you can't modify the utility class. |
| [Introduce Local Extension](introduce-local-extension.md) | Subclass or wrap a utility class to add several missing methods. |
