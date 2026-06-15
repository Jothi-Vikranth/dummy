# Inline Class

*Moving Features between Objects · refactoring.guru/inline-class*

**Problem** — A class does almost nothing, holds no real responsibility, and has no expected future growth.

**Solution** — Move all of its features into another class and delete it.

**Why**
- Needed after features have been moved out of a class, leaving it nearly empty.
- Removes unnecessary structural complexity.

**How to**
1. In the recipient class, create public fields and methods matching the donor, delegating to the donor's equivalents.
2. Replace all references to the donor class with the recipient's fields and methods.
3. Test, then use **Move Method** and **Move Field** to fully transfer remaining functionality.
4. Delete the now-empty donor class.

**Payoff**
- Eliminating needless classes frees up memory on the computer — and bandwidth in your head.
- Simpler overall structure (treats Lazy Class, Shotgun Surgery, Speculative Generality).

**Watch out** — This is the inverse of **Extract Class**; don't inline a class you'll soon need to split again.
