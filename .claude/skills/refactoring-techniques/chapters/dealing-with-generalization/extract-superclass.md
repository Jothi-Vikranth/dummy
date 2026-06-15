# Extract Superclass

*Dealing with Generalization · refactoring.guru/extract-superclass*

**Problem** — You have two classes with common fields and methods.

**Solution** — Create a shared superclass and move all the identical fields and methods to it.

**Why**
- Classes performing similar tasks duplicate code; inheritance is the built-in mechanism to simplify this, though the similarity often goes unnoticed until both classes exist.

**How to**
1. Create an abstract superclass.
2. Use **Pull Up Field**, **Pull Up Method**, and **Pull Up Constructor Body** to move common functionality up, starting with fields the common methods need.
3. Replace subclass usage with the new superclass in client code (e.g. type declarations).

**Payoff**
- Code deduplication — common fields and methods now live in one place only.

**Watch out** — Can't be applied to classes that already have a superclass.
