# Change Bidirectional Association to Unidirectional

*Organizing Data · refactoring.guru/change-bidirectional-association-to-unidirectional*

**Problem** — A bidirectional association exists, but one of the classes no longer uses the other's features.

**Solution** — Remove the unused association direction.

**Why**
- Bidirectional associations are harder to maintain (extra code to create and delete relationships correctly).
- Cyclic references can prevent garbage collection.
- Mutual knowledge means the classes cannot be used separately.

**How to**
1. Verify the association is unused, obtainable another way (e.g. a query), or passable as a parameter.
2. Replace field usage with parameter passing or alternative retrieval.
3. Delete the assignment code for the associated object.
4. Remove the now-unnecessary field.

**Payoff**
- Simplifies the class that no longer needs the relationship (less code to maintain).
- Reduces coupling; independent classes are easier to change in isolation.
