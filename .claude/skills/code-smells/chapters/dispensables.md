# Dispensables

A dispensable is something pointless and unneeded whose absence would make the code cleaner, more efficient, and easier to understand.

Smells in this family: Comments, Duplicate Code, Lazy Class, Data Class, Dead Code, Speculative Generality.

---

## Comments

**Signs and Symptoms**
- A method is filled with explanatory comments.

**Reasons for the Problem**
Comments are written with good intentions when code isn't intuitive — but they mask underlying problems better solved by clearer structure. The best comment is a good name for a method or class.

**Treatment**
- **Extract Variable** — explain a complex expression by splitting it into well-named subexpressions.
- **Extract Method** — for a commented block of code; use the comment text to name the new method.
- **Rename Method** — when a method needs a comment to explain what it does.
- **Introduce Assertion** — when a comment describes rules about required system state.

**Payoff**
- Code becomes more intuitive and obvious.

**When to Ignore**
- Comments are valuable when explaining *why* something is done a certain way, and when explaining complex algorithms after other simplifications have been exhausted.

---

## Duplicate Code

**Signs and Symptoms**
- Two code fragments look almost identical.

**Reasons for the Problem**
Multiple programmers working in parallel may unknowingly write similar code. Subtler duplication does the same thing while looking different. Sometimes it's deliberate copy-paste under deadline pressure.

**Treatment**
- **Extract Method** — for duplication within one class.
- **Pull Up Field** / **Pull Up Constructor Body** / **Form Template Method** — for duplication across sibling subclasses.
- **Substitute Algorithm** — when duplicates do the same thing via different algorithms; keep the clearest.
- **Extract Superclass** — for duplication in two unrelated classes.
- **Extract Class** — when extracting a superclass isn't appropriate.
- **Consolidate Conditional Expression** / **Consolidate Duplicate Conditional Fragments** — for duplication inside or around conditionals.

**Payoff**
- Simplifies structure and shortens code, making it easier to understand and cheaper to maintain.

**When to Ignore**
- In rare cases, merging identical fragments can make the code less intuitive and obvious.

---

## Lazy Class

**Signs and Symptoms**
- A class doesn't do enough to earn its keep; understanding and maintaining it always costs time and money.

**Reasons for the Problem**
A class may have been shrunk by refactoring, or designed to support future development that never materialized.

**Treatment**
- **Inline Class** — for components that are nearly nonexistent.
- **Collapse Hierarchy** — for nearly useless subclasses.

**Payoff**
- Reduced code size.
- Easier maintenance.

**When to Ignore**
- Sometimes a Lazy Class is created intentionally to clarify intentions for future development. Balance clarity against simplicity.

---

## Data Class

**Signs and Symptoms**
- A class contains only fields and crude getters/setters.
- It's just a container for data manipulated by other classes; it can't operate independently on its own data.

**Reasons for the Problem**
The true power of objects is that they contain behavior — operations on their data. New classes often start as public fields plus accessors, failing to leverage OO principles.

**Treatment**
- **Encapsulate Field** — hide public fields behind accessors.
- **Encapsulate Collection** — for collection-typed fields.
- **Move Method** (supported by **Extract Method**) — move behavior from client code into the data class.
- **Remove Setting Method** / **Hide Method** — eliminate setters and accessors that shouldn't be public.

**Payoff**
- Operations on the data are gathered in one place instead of scattered.
- Helps reveal duplication in client code.

---

## Dead Code

**Signs and Symptoms**
- A variable, parameter, field, method, or class is no longer used (usually because it's obsolete).

**Reasons for the Problem**
When requirements change or corrections are made, the old code isn't cleaned up. Dead branches also appear in complex conditionals that become unreachable.

**Treatment**
- **Delete** the unused code and unneeded files.
- **Inline Class** or **Collapse Hierarchy** — if a subclass/superclass is no longer needed.
- **Remove Parameter** — for unused method parameters.

**Payoff**
- Reduced code size.
- Simpler support and maintenance.

---

## Speculative Generality

**Signs and Symptoms**
- An unused class, method, field, or parameter created "just in case" for future features that never arrived.

**Reasons for the Problem**
Code built to support anticipated future needs that didn't materialize, leaving extra complexity to understand and maintain.

**Treatment**
- **Collapse Hierarchy** — for unnecessary abstract classes.
- **Inline Class** — for delegating to an almost-useless class.
- **Inline Method** — for methods without much function.
- **Remove Parameter** — for unused parameters.

**Payoff**
- Slimmer code.
- Easier support.

**When to Ignore**
- If you're writing a framework, generality not used by the framework itself but needed by its users is reasonable.
- Before deleting, verify the elements aren't used by unit tests (which may rely on internal access).
