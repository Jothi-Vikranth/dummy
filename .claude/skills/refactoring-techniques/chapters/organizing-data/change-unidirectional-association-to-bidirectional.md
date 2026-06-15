# Change Unidirectional Association to Bidirectional

*Organizing Data · refactoring.guru/change-unidirectional-association-to-bidirectional*

**Problem** — Two classes each need features of the other, but the association runs in only one direction.

**Solution** — Add the missing reverse association to the class that needs it.

**Why**
- Client code increasingly needs access to both directions.
- Computing the reverse association on the fly can be complex and inefficient.

**How to**
1. Add a field for the reverse association.
2. Designate a "dominant" class to manage association creation/updates.
3. Create helper methods in the "non-dominant" class to set its side.
4. Have dominant-class methods call the associated object's helper methods.
5. If the non-dominant class originally controlled the association, add methods in the dominant class and delegate to them.

**Payoff**
- Eliminates complex reverse-association calculations.
- Keeps the reverse association directly available in code.

**Watch out** — Bidirectional associations are harder to implement and maintain, make classes interdependent, and increase coupling.
