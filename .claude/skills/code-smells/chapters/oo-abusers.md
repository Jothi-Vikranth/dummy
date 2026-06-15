# Object-Orientation Abusers

Smells that represent incomplete or incorrect application of object-oriented principles. Rather than leveraging polymorphism, inheritance, and encapsulation, the code works against them.

Smells in this family: Switch Statements, Temporary Field, Refused Bequest, Alternative Classes with Different Interfaces.

---

## Switch Statements

**Signs and Symptoms**
- A complex `switch` operator or sequence of `if` statements.

**Reasons for the Problem**
Relatively rare use of `switch`/`case` is a hallmark of object-oriented code. A single switch's logic is often scattered across the program, so adding a new condition means finding and editing every copy. Rule of thumb: when you see `switch`, think polymorphism.

**Treatment**
- **Extract Method** then **Move Method** — isolate the switch and move it into the class where polymorphism is needed.
- **Replace Type Code with Subclasses** or **Replace Type Code with State/Strategy** — to set up the polymorphic structure.
- **Replace Conditional with Polymorphism** — once the hierarchy exists, distribute the branches across subclasses.
- **Replace Parameter with Explicit Methods** — if the switch is small and the parameter values are stable.
- **Introduce Null Object** — to remove checks for a null value among the branches.

**Payoff**
- Improved code organization.

**When to Ignore**
- When a `switch` performs simple actions, changing the code isn't worth it.
- `switch` operators are legitimately used by factory patterns (Factory Method, Abstract Factory) to select the class to create.

---

## Temporary Field

**Signs and Symptoms**
- Fields that get values (and are needed) only under certain circumstances; outside those, they're empty.

**Reasons for the Problem**
Often created for an algorithm needing many inputs — instead of a long parameter list, the programmer stores the data in fields used only by that algorithm. The result is confusing: you expect data in object fields, but they're almost always empty.

**Treatment**
- **Extract Class** — move the temporary fields and the code that uses them into a separate class (a method object).
- **Introduce Null Object** — instead of conditionals that check the temporary fields for existence, implement the missing behavior as a null object.

**Payoff**
- Better code clarity and organization.

---

## Refused Bequest

**Signs and Symptoms**
- A subclass uses only some of the methods and properties inherited from its parents. Unneeded methods go unused or are redefined to throw exceptions.

**Reasons for the Problem**
Inheritance was created merely to reuse code in a superclass, even though the superclass and subclass are actually very different.

**Treatment**
- **Replace Inheritance with Delegation** — if inheritance makes no sense and the subclass really has nothing in common with the superclass.
- **Extract Superclass** — if inheritance is appropriate: create a new parent, move the common fields/methods into it, and have both classes inherit from it, removing the unneeded members from the subclass.

**Payoff**
- Improves code clarity and organization — no more wondering why `Dog` inherits from `Chair` just because both have four legs.

---

## Alternative Classes with Different Interfaces

**Signs and Symptoms**
- Two classes perform identical functions but have different method names.

**Reasons for the Problem**
Whoever created one class probably didn't know a functionally equivalent class already existed.

**Treatment**
Bring the interfaces to a common denominator:
- **Rename Method** — make method names identical across the alternative classes.
- **Move Method**, **Add Parameter**, **Parameterize Method** — make the signatures and implementations match.
- **Extract Superclass** — if only part of the functionality is duplicated; the existing classes become subclasses.
- After applying the above, you may be able to **delete one of the classes**.

**Payoff**
- Removes duplicated code, making the result less bulky.
- More readable — no guessing why a second class does the same thing as the first.

**When to Ignore**
- Sometimes merging is impossible or pointless — e.g. the alternative classes live in different libraries that each have their own version.
