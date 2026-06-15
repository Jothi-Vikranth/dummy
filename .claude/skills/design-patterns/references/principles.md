# Software Design Principles

The *why* behind the catalog. Most patterns in this skill are applications of these principles. Reach for this file when reviewing a design, justifying a refactor, or deciding whether a pattern is even warranted.

## Features of good design

- **Code reuse** cuts cost and time-to-market, but reuse is hard in practice: tight coupling, dependencies on concrete classes instead of interfaces, and hardcoded operations all reduce flexibility. Patterns increase reuse at a level **between** raw classes and full frameworks — lower-risk than building a framework, because you reuse design ideas independently of concrete code.
- **Extensibility** — *change is the only constant.* You understand the problem better after shipping v1; external constraints shift; and a happy client always asks for more. Seasoned developers design for **future change** up front.

## The three core principles

### Encapsulate what varies
> Identify the aspects of your application that vary and separate them from what stays the same.

Goal: **minimize the effect of change**. Isolate the volatile parts into independent modules (like sealed compartments in a ship's hull) so a change damages only one compartment.

- **Method level:** extract the volatile logic into its own method — e.g. pull tax math out of `getOrderTotal()` into `getTaxRate(country)`.
- **Class level:** when the extracted behavior grows its own helper fields/methods and blurs the host class's responsibility, move it into a separate class (e.g. a `TaxCalculator` the `Order` delegates to).

### Program to an interface, not an implementation
> Depend on abstractions, not on concrete classes.

A design is flexible if you can extend it without breaking existing code. To make two classes collaborate flexibly:

1. Determine exactly what one object needs from the other (which methods).
2. Describe those methods in a new interface or abstract class.
3. Make the dependency implement that interface.
4. Make the dependent class rely on the **interface**, not the concrete class.

The result is more complicated than direct coupling and yields no *immediate* benefit — apply it where you genuinely expect an extension point.

### Favor composition over inheritance
Inheritance is the obvious way to reuse code, but it carries caveats that surface only once the codebase is large:

- A subclass **can't reduce** the superclass interface — you must implement every abstract method, used or not.
- Overrides must stay **behavior-compatible** with the base (subclass objects may be passed where the superclass is expected).
- Inheritance **breaks encapsulation** — the subclass sees the parent's internals.
- Subclasses are **tightly coupled** to superclasses; a parent change can break children.
- Reusing code across **multiple dimensions** via inheritance causes a combinatorial explosion of subclasses (cargo × engine × navigation).

**Composition** ("has a") solves the multi-dimension problem: extract each dimension into its own hierarchy and **delegate** to those objects — which also lets you swap behavior **at runtime**. (This is essentially the **Strategy** pattern.) The principle applies to **aggregation** too (object references another without owning its lifecycle).

## SOLID

Five principles (Robert C. Martin) to make designs more understandable, flexible, and maintainable. **Be pragmatic** — applying all of them everywhere over-complicates the code; striving for them is good, dogma is not.

### S — Single Responsibility Principle
> A class should have just one reason to change.

Each class is responsible for a single part of the functionality, fully encapsulated within it. Main goal: **reduce complexity**. The payoff appears as the program grows — when a class does too many things, every one of those things forces edits and risks breaking the others. *Example:* split `Employee` (data) from timesheet-report formatting into separate classes.

### O — Open/Closed Principle
> Classes should be open for extension but closed for modification.

A class is **open** if you can extend it (subclass, add behavior); **closed** if it's complete and its interface is stable for clients to rely on. Keep working code from breaking when adding features: instead of editing a tested class, extend it. *Caveat:* this is for **new features**, not bug fixes — a child class shouldn't inherit responsibility for a parent's bug. *Example:* extract hardcoded shipping methods from `Order` into `Shipping` implementations (the **Strategy** pattern) so a new method needs no `Order` changes.

### L — Liskov Substitution Principle
> You should be able to pass a subclass object anywhere the parent is expected, without breaking the client.

A subclass must stay **behavior-compatible** — extend the base behavior, don't replace it. Formal checklist for an overriding method:

- **Parameter types** must match or be **more abstract** than the base (`feed(Cat)` → `feed(Animal)` is OK; → `feed(BengalCat)` breaks clients).
- **Return type** must match or be a **subtype** of the base (inverse of params): `buyCat(): Cat` → `buyCat(): BengalCat` is OK; → `buyCat(): Animal` breaks clients.
- Must **not throw new exception types** the base method isn't expected to throw.
- Must **not strengthen pre-conditions** (e.g. newly rejecting negative ints the base accepted).
- Must **not weaken post-conditions** (e.g. leaving DB connections open the base would close).
- Must **preserve the superclass's invariants**.
- Must **not change private fields** of the superclass (possible via reflection / in Python, JS).

*Example:* a `ReadOnlyDocument` subclass whose `save()` throws violates LSP **and** open/closed; fix by making the read-only document the **base** class and the writable document the subclass that *adds* saving.

### I — Interface Segregation Principle
> Clients shouldn't be forced to depend on methods they don't use.

Break "fat" interfaces into granular, specific ones; a class implements only what it needs. Otherwise a change to the fat interface breaks clients that never used the changed methods. A class can implement several refined interfaces at once. *Caveat:* don't over-split — more interfaces means more complexity; keep the balance. *Example:* split a broad `CloudProvider` interface so providers lacking some Amazon-only features aren't forced into stubs.

### D — Dependency Inversion Principle
> High-level classes shouldn't depend on low-level classes. Both should depend on abstractions. Abstractions shouldn't depend on details; details should depend on abstractions.

- **Low-level classes** do basic operations (disk, network, database).
- **High-level classes** hold business logic that directs the low-level ones.

Naively, business logic ends up depending on primitive low-level classes. Invert it:

1. Describe interfaces for low-level operations **in business terms** (`openReport(file)`, not `openFile/readBytes/closeFile`) — these count as high-level.
2. Make high-level classes depend on those interfaces, not concrete low-level classes.
3. Have low-level classes implement them — reversing the dependency direction.

Often pairs with open/closed: you can extend low-level classes for different business logic without breaking existing code.
