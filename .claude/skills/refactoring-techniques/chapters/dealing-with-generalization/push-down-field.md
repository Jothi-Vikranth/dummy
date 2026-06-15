# Push Down Field

*Dealing with Generalization · refactoring.guru/push-down-field*

**Problem** — A field is used only in a few subclasses rather than across the whole hierarchy.

**Solution** — Move the field to those subclasses.

**Why**
- A field planned for universal use is actually needed only in some subclasses.
- Happens when planned features don't materialize or functionality is extracted out.

**How to**
1. Declare the field in all the necessary subclasses.
2. Remove the field from the superclass.

**Payoff**
- Improves internal class coherence — the field lives where it's actually used.
- Enables independent development across subclasses when moving to several at once.
- Helps eliminate the **Refused Bequest** smell.
