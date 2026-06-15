# Push Down Method

*Dealing with Generalization · refactoring.guru/push-down-method*

**Problem** — Behavior implemented in a superclass is used by only one (or a few) subclasses.

**Solution** — Move that behavior to the subclasses.

**Why**
- A method intended to be universal is actually used by only one subclass.
- Often occurs after partial removal of functionality from a hierarchy.
- If several but not all subclasses need it, consider an intermediate subclass to avoid duplication.

**How to**
1. Declare the method in the subclass and copy its code from the superclass.
2. Remove the method from the superclass.
3. Find all call sites and verify it's called from the right subclass.

**Payoff**
- Improves class coherence — the method lives where you expect to see it.
