# Dealing with Generalization

Abstraction has its own family of refactorings, mostly concerned with moving functionality along the class inheritance hierarchy, creating new classes and interfaces, removing redundant ones, and swapping inheritance for delegation and vice versa. Use these to hoist shared behavior upward, push specialized behavior downward, and keep the hierarchy honest about which classes truly extend which.

| Technique | What it does |
| --- | --- |
| [Pull Up Field](pull-up-field.md) | Moves a field shared by subclasses up into the superclass. |
| [Pull Up Method](pull-up-method.md) | Makes duplicate subclass methods identical, then moves them to the superclass. |
| [Pull Up Constructor Body](pull-up-constructor-body.md) | Extracts shared subclass constructor code into a superclass constructor. |
| [Push Down Field](push-down-field.md) | Moves a field used by only a few subclasses down out of the superclass. |
| [Push Down Method](push-down-method.md) | Moves superclass behavior used by only some subclasses down into them. |
| [Extract Subclass](extract-subclass.md) | Creates a subclass for features used only in certain cases. |
| [Extract Superclass](extract-superclass.md) | Creates a shared superclass for two classes with common members. |
| [Extract Interface](extract-interface.md) | Moves a shared portion of an interface into its own interface. |
| [Collapse Hierarchy](collapse-hierarchy.md) | Merges a subclass and superclass that have become nearly identical. |
| [Form Template Method](form-template-method.md) | Hoists shared algorithm structure up, leaving differing steps in subclasses. |
| [Replace Inheritance with Delegation](replace-inheritance-with-delegation.md) | Swaps inheritance for a delegated field when only part of the superclass is used. |
| [Replace Delegation with Inheritance](replace-delegation-with-inheritance.md) | Replaces wholesale delegating methods with inheritance from the delegate. |
