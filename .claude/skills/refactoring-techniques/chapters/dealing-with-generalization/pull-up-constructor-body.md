# Pull Up Constructor Body

*Dealing with Generalization · refactoring.guru/pull-up-constructor-body*

**Problem** — Your subclasses have constructors with code that is mostly identical.

**Solution** — Create a superclass constructor, move the shared code into it, and call it from the subclass constructors.

**Why**
- Subclasses can't inherit constructors in Java, so common init is duplicated.
- The superclass constructor runs first (Java/C++), so only beginning-of-constructor common code can be extracted.
- Subclass constructors may take different parameters — extract only what the superclass truly needs.

**How to**
1. Create a constructor in the superclass.
2. Extract the common code from the start of each subclass constructor into it (move as much common code as possible to the beginning first).
3. Place the superclass constructor call on the first line of each subclass constructor.

**Payoff**
- Eliminates duplicate code across subclass constructors.
