# Introduce Parameter Object

*Simplifying Method Calls · refactoring.guru/introduce-parameter-object*

**Problem** — Your methods share a repeating group of parameters, creating duplication and scattered handling.

**Solution** — Replace the group with a single cohesive object.

**Why**
- Identical parameter groups recur across multiple methods.
- Related operations are scattered; moving them onto the parameter object centralizes data handling.

**How to**
1. Create a new immutable class to represent the parameter group.
2. Add it as a parameter via **Add Parameter**; pass the new object in all calls.
3. Delete the old parameters one at a time, substituting references to the object's fields; test after each removal.
4. Consider moving related methods into the new class via **Move Method** or **Extract Method**.

**Payoff** — A single named object reads better than scattered parameters; removes parameter duplication that often goes unnoticed.

**Watch out** — Moving data without behavior risks creating a Data Class smell.
