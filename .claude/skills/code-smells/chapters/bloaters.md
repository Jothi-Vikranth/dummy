# Bloaters

Code, methods, and classes that have grown to gargantuan proportions that are hard to work with. These smells don't appear all at once — they accumulate gradually as a program evolves and nobody makes an effort to eradicate them.

Smells in this family: Long Method, Large Class, Primitive Obsession, Long Parameter List, Data Clumps.

---

## Long Method

**Signs and Symptoms**
- A method contains too many lines of code.
- Rule of thumb: any method longer than ten lines should make you start asking questions.

**Reasons for the Problem**
Like the proverbial frog in boiling water, code is gradually added to a method and nothing is ever taken out. Since writing code is easier than reading it, developers keep adding to an existing method rather than creating a new one.

**Treatment**
- **Extract Method** — reduce method length by pulling parts into their own methods.
- **Replace Temp with Query** — eliminate temporary variables.
- **Introduce Parameter Object** / **Preserve Whole Object** — if local variables and parameters interfere with extracting a method.
- **Replace Method with Method Object** — if all else fails, move the whole method into a separate object.
- **Decompose Conditional** — to handle conditionals and loops.

**Payoff**
- Classes with short methods live longest; the longer a method is, the harder it is to understand and maintain.
- Shorter methods help eliminate hidden duplicate code.
- The extra method calls have negligible performance impact in practice.

---

## Large Class

**Signs and Symptoms**
- A class contains many fields, methods, and lines of code.

**Reasons for the Problem**
Classes usually start small but grow as the program develops. As with long methods, programmers find it mentally less taxing to put a new feature in an existing class than to create a new one.

**Treatment**
- **Extract Class** — if part of the behavior can be spun off into a separate component.
- **Extract Subclass** — if part of the behavior can be implemented in different ways or is used only in rare cases.
- **Extract Interface** — if you need to list the operations and behaviors clients can use.
- **Duplicate Observed Data** — if the class is responsible for a GUI, move some data and behavior to a separate domain object (may require keeping synchronized copies in two places).

**Payoff**
- Spares developers from remembering a large number of attributes.
- Splitting often avoids duplication of code and functionality.

---

## Primitive Obsession

**Signs and Symptoms**
- Using primitives instead of small objects for simple tasks (currency, ranges, phone-number strings, etc.).
- Using constants to encode information (e.g. `USER_ADMIN_ROLE = 1`).
- Using string constants as field names for indexing data arrays.

**Reasons for the Problem**
Creating a primitive field is easier than making a whole class — so it's done for each field, and the class becomes unwieldy. Primitives are also used to "simulate" types (sets of number/string constants) and to index large data arrays.

**Treatment**
- **Replace Data Value with Object** — group related primitive fields into their own class and move associated behavior there.
- **Introduce Parameter Object** / **Preserve Whole Object** — if primitive fields are used as method parameters.
- **Replace Type Code with Class**, **Replace Type Code with Subclasses**, or **Replace Type Code with State/Strategy** — for complicated data coded in variables.
- **Replace Array with Object** — if there are data arrays among the variables.

**Payoff**
- More flexible code via objects instead of primitives.
- Better understandability and organization — operations on the data live in one place.
- Easier to find duplicate code.

---

## Long Parameter List

**Signs and Symptoms**
- More than three or four parameters for a method.

**Reasons for the Problem**
Often appears after several algorithms are merged into one method (with parameters controlling which runs). Also a byproduct of making classes more independent — created objects get passed in as parameters instead of being built internally.

**Treatment**
- **Replace Parameter with Method Call** — if an argument is just the result of another object's method call, make that call inside the method.
- **Preserve Whole Object** — if arguments come from one object, pass the whole object instead of pulling out individual values.
- **Introduce Parameter Object** — merge several unrelated data elements into a single parameter object.

**Payoff**
- More readable, shorter code.
- May reveal previously unnoticed duplicate code.

**When to Ignore**
- Don't remove parameters if doing so would create an unwanted dependency between classes.

---

## Data Clumps

**Signs and Symptoms**
- The same group of variables appears in many places (e.g. parameters for connecting to a database).

**Reasons for the Problem**
Usually due to poor program structure or "copypasta programming." Test: delete one of the data values — if the others no longer make sense, the group belongs together in an object.

**Treatment**
- **Extract Class** — if repeating data forms the fields of a class, move them into their own class.
- **Introduce Parameter Object** — if the clumps appear in method parameters, set them off as a class.
- **Preserve Whole Object** — pass the entire data object to a method instead of individual fields.

**Payoff**
- Better understanding and organization; operations on the data are gathered in one place.
- Reduces code size.

**When to Ignore**
- Passing a whole object instead of primitive values may create an undesirable dependency between two classes.
