# Preserve Whole Object

*Simplifying Method Calls · refactoring.guru/preserve-whole-object*

**Problem** — Several values are pulled out of one object and passed as separate parameters, making call sites brittle when the data needs change.

**Solution** — Pass the whole object instead of the individual extracted values.

**Why**
- Centralizes data extraction in one place instead of across many call sites.
- Avoids updating multiple locations when the method's data needs change.

**How to**
1. Add a new parameter for the object that holds the needed values.
2. Remove old parameters one at a time, replacing them with calls to the object's accessors; test after each change.
3. Delete the getter code that preceded the method call.

**Payoff** — A single object with a comprehensible name replaces a hodgepodge of parameters; no need to rewrite call sites when the method later needs more data from the object.

**Watch out** — Coupling the method to a specific object's interface can reduce its flexibility across different data sources.
