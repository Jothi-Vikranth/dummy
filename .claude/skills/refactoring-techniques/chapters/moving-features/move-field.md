# Move Field

*Moving Features between Objects · refactoring.guru/move-field*

**Problem** — A field is used more in another class than in the class that owns it.

**Solution** — Create the field in the class that needs it and redirect all users of the old field to the new location.

**Why**
- Often accompanies **Extract Class**.
- Keeps data with the methods that use it most.
- Corrects fields that simply belong elsewhere (treats Shotgun Surgery, Parallel Inheritance Hierarchies, Inappropriate Intimacy).

**How to**
1. If the field is public, encapsulate it first (make it private with accessors).
2. Create the field plus access methods in the target class.
3. Decide how to reference the target object (a field, or a method returning it).
4. Replace all references to the old field with calls to the target class.
5. Delete the original field.

**Payoff**
- Related data consolidated with its behavior.
- Reduced duplication and tangled access across classes.
