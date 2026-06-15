# Change Preventers

Smells where changing one part of the code forces many changes elsewhere. This complicates development and drives up its cost.

Smells in this family: Divergent Change, Shotgun Surgery, Parallel Inheritance Hierarchies.

---

## Divergent Change

**Signs and Symptoms**
- You find yourself changing many unrelated methods when you make a single change to a class.
- Example: adding a new product type requires changing the methods for finding, displaying, and ordering products.

**Reasons for the Problem**
Often due to poor program structure or "copypasta programming." One class is doing the job of several.

**Treatment**
- **Extract Class** — split up the class's differing responsibilities.
- **Extract Superclass** / **Extract Subclass** — if different classes share the same behavior, combine them through inheritance.

**Payoff**
- Improves code organization.
- Reduces code duplication.
- Simplifies support.

---

## Shotgun Surgery

**Signs and Symptoms**
- Any modification requires many small changes across many different classes.

**Reasons for the Problem**
A single responsibility has been split across a large number of classes — possibly after overzealous Divergent Change refactoring.

**Treatment**
- **Move Method** and **Move Field** — move the scattered behaviors into a single class.
- Create a new class if none is appropriate.
- **Inline Class** — if moving code leaves the original classes nearly empty, fold the now-redundant classes in.

**Payoff**
- Better organization.
- Less code duplication.
- Easier maintenance.

---

## Parallel Inheritance Hierarchies

**Signs and Symptoms**
- Every time you create a subclass in one hierarchy, you must create a corresponding subclass in another.

**Reasons for the Problem**
All was well while the hierarchy stayed small, but new classes have made changes harder and harder.

**Treatment**
De-duplicate in two steps:
1. Make instances of one hierarchy refer to instances of the other.
2. Remove the hierarchy in the referred class using **Move Method** and **Move Field**.

**Payoff**
- Reduces code duplication.
- Can improve code organization.

**When to Ignore**
- Sometimes parallel hierarchies are just a way to avoid an even bigger architectural mess. If de-duplication produces uglier code, step away — you may be refactoring wrongly, or the code may not be that bad.
