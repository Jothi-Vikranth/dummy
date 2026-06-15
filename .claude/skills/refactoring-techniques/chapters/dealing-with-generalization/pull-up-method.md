# Pull Up Method

*Dealing with Generalization · refactoring.guru/pull-up-method*

**Problem** — Your subclasses have methods that perform similar work.

**Solution** — Make the methods identical, then move them to the superclass.

**Why**
- Subclasses developed independently produce duplicate or near-duplicate methods.
- Avoids maintaining the same change across multiple locations.

**How to**
1. Investigate similar methods; if not identical, format them to match.
2. If methods use different parameters, standardize them for the superclass version.
3. Copy the method to the superclass, resolving subclass-specific dependencies via **Pull Up Field**, **Self-Encapsulate Field**, **Pull Up Method**, or abstract method declarations.
4. Remove the methods from the subclasses.
5. Check call sites to potentially replace subclass usage with the superclass.

**Payoff**
- Removes duplicate code — changes happen in one place.
- Handles subclasses that redefine a superclass method but do essentially the same work.
