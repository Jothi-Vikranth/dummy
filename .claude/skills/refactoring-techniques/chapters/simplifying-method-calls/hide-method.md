# Hide Method

*Simplifying Method Calls · refactoring.guru/hide-method*

**Problem** — A method isn't used by other classes, or is only called within its own class hierarchy.

**Solution** — Make the method private or protected to restrict its visibility.

**Why**
- Classes evolve richer interfaces that make some accessors unnecessary.
- As functionality grows, simple getters/setters become redundant.

**How to**
1. Identify methods that can be tightened, using static analysis and unit tests.
2. Make each method as private as possible.

**Payoff** — Easier evolution — you only worry about not breaking the current class; clarifies which methods form the real public interface.
