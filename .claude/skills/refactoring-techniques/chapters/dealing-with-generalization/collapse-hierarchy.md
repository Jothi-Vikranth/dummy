# Collapse Hierarchy

*Dealing with Generalization · refactoring.guru/collapse-hierarchy*

**Problem** — You have a class hierarchy in which a subclass is practically the same as its superclass.

**Solution** — Merge the subclass and superclass.

**Why**
- Classes have become nearly identical through code evolution.
- Features were removed or methods relocated, creating redundancy.

**How to**
1. Choose which class to eliminate (superclass or subclass).
2. Use **Pull Up**/**Push Down Field** and **Method** to consolidate code into the surviving class.
3. Replace all references to the deleted class with the remaining class.
4. Delete the now-empty class.

**Payoff**
- Reduces program complexity — fewer classes to keep straight.
- Easier navigation when methods are centralized rather than scattered.

**Watch out** — With multiple subclasses, collapsing can violate the Liskov substitution principle by creating illogical inheritance chains (e.g. making `Plane` inherit from `Car`).
