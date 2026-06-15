# Separate Query from Modifier

*Simplifying Method Calls · refactoring.guru/separate-query-from-modifier*

**Problem** — A method both returns a value and modifies object state, so it's unclear whether calling it has side effects.

**Solution** — Split it into two methods: one returns the value, the other modifies the object.

**Why**
- Implements Command/Query separation.
- Prevents unintended state changes when merely retrieving data.
- Eliminates hidden side effects that cause runtime errors.

**How to**
1. Create a new query method that returns the original method's output.
2. Change the original method to return the result of the query method.
3. Replace all calls to the original with calls to the query method, placing the modifier call immediately before it.
4. Remove the value-returning code from the original (modifier) method.

**Payoff** — Query methods can be called freely without worrying about side effects; clearer intent and safer execution.

**Watch out** — Sometimes it's convenient to get data after a command (e.g. how many database rows a delete removed).
