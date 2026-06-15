# Behavioral Patterns

Behavioral patterns are concerned with algorithms and the assignment of responsibilities between objects. They describe patterns of communication between objects and how they interact to distribute responsibility.

## Table of Contents

1. [Chain of Responsibility](#chain-of-responsibility)
2. [Command](#command)
3. [Iterator](#iterator)
4. [Mediator](#mediator)
5. [Memento](#memento)
6. [Observer](#observer)
7. [State](#state)
8. [Strategy](#strategy)
9. [Template Method](#template-method)
10. [Visitor](#visitor)

---

## Chain of Responsibility

**Intent:** Pass requests along a chain of handlers. Each handler decides either to process the request or pass it to the next handler.

**Problem it solves:** You need to process a request through multiple handlers, but the exact handler isn't known beforehand. You want to decouple senders from receivers.

**Use cases:**
- Event handling systems (UI event bubbling)
- Middleware pipelines (authentication → logging → validation)
- Support ticket escalation (tech support → manager → director)
- Request filtering and processing

**Key participants:** Handler (interface), ConcreteHandlers (process or forward), Client (initiates request)

**Real-world analogy:** Tech support call—first-level support tries to help; if they can't, escalates to specialist, then manager. The call moves through the chain until resolved.

→ **Full details:** See [chain-of-responsibility.md](chain-of-responsibility.md)

---

## Command

**Intent:** Encapsulate a request as an object, allowing you to parameterize, queue, log, and support undoable operations.

**Problem it solves:** You need to decouple the object that invokes an operation from the object that performs it. You want to queue, schedule, or undo operations.

**Use cases:**
- Undo/redo functionality
- Transaction systems
- Task scheduling and queuing
- Macro recording
- GUI button actions

**Key participants:** Command (interface), ConcreteCommand (implements execute), Invoker (asks command to execute), Receiver (knows how to perform), Client (creates commands)

**Real-world analogy:** Restaurant order—waiter (invoker) takes your order (command) to the kitchen (receiver). The order slip encapsulates all information needed without waiter knowing how to cook.

→ **Full details:** See [command.md](command.md)

---

## Iterator

**Intent:** Traverse elements of a collection without exposing its underlying representation (list, stack, tree, etc.).

**Problem it solves:** Collections have different storage mechanisms, but clients need a uniform way to traverse all elements without knowing internals.

**Use cases:**
- Traversing collections (lists, trees, graphs)
- Providing multiple traversal algorithms
- Hiding collection complexity from clients
- Lazy evaluation of elements

**Key participants:** Iterator (interface with next(), hasNext()), ConcreteIterator (implements traversal), Aggregate (collection interface), ConcreteAggregate (returns iterator)

**Real-world analogy:** Rome tourist guide—visits attractions in sequence. You don't need to know the city layout; just follow the guide. Different guides offer different routes through the same city.

→ **Full details:** See [iterator.md](iterator.md)

---

## Mediator

**Intent:** Reduce chaotic dependencies between objects by restricting direct communications and forcing them to collaborate via a mediator object.

**Problem it solves:** Many objects communicate with many others, creating a tangled web of dependencies. Changes to one class require changes to many others.

**Use cases:**
- UI dialog coordination (form fields affecting each other)
- Chat rooms (users don't message directly, go through server)
- Air traffic control (planes don't communicate directly)
- Event aggregation systems

**Key participants:** Mediator (interface), ConcreteMediator (coordinates colleagues), Colleague (components that communicate via mediator)

**Real-world analogy:** Air traffic control tower—pilots don't talk to each other directly. All communication goes through the tower, which coordinates takeoffs, landings, and prevents collisions.

→ **Full details:** See [mediator.md](mediator.md)

---

## Memento

**Intent:** Capture and externalize an object's internal state so it can be restored later, without violating encapsulation.

**Problem it solves:** You need to save/restore an object's state (for undo), but the state includes private fields that shouldn't be exposed.

**Use cases:**
- Undo mechanisms
- Checkpoints in games
- Transaction rollback
- State snapshots for debugging

**Key participants:** Originator (object whose state is saved), Memento (stores state snapshot), Caretaker (keeps mementos, doesn't examine contents)

**Real-world analogy:** Photography—a photo captures a moment in time. Looking at old photos lets you "restore" memories of how things were, without needing to remember every detail.

→ **Full details:** See [memento.md](memento.md)

---

## Observer

**Intent:** Define a one-to-many dependency so that when one object changes state, all dependents are notified and updated automatically.

**Problem it solves:** Multiple objects need to react when another object changes, but you don't want tight coupling between them.

**Use cases:**
- Event handling systems
- MVC architecture (model notifies views)
- Distributed event handling
- Newsletter subscriptions
- Real-time data feeds

**Key participants:** Subject (maintains observer list, sends notifications), Observer (interface for receiving updates), ConcreteObservers (react to updates)

**Real-world analogy:** Newspaper subscription—instead of checking the store daily, you subscribe. Publisher sends newspapers to all subscribers when new edition is ready.

→ **Full details:** See [observer.md](observer.md)

---

## State

**Intent:** Allow an object to alter its behavior when its internal state changes, appearing to change its class.

**Problem it solves:** An object behaves differently depending on its current state, and the number of states and transitions is large. Giant conditionals become unmaintainable.

**Use cases:**
- Document workflows (Draft → Moderation → Published)
- Connection states (Connecting → Connected → Disconnected)
- Vending machines
- Game character states (Idle → Running → Jumping)

**Key participants:** Context (maintains current state), State (interface for state-specific behavior), ConcreteStates (implement behaviors for each state)

**Real-world analogy:** Phone behavior changes based on state—locked (ignore most input), unlocked (respond to touch), ringing (show answer/decline). Same device, different behaviors.

→ **Full details:** See [state.md](state.md)

---

## Strategy

**Intent:** Define a family of algorithms, encapsulate each one, and make them interchangeable. Strategy lets the algorithm vary independently from clients that use it.

**Problem it solves:** You need different variants of an algorithm and want to switch between them at runtime without massive conditionals.

**Use cases:**
- Sorting algorithms (quicksort, mergesort, bubblesort)
- Payment methods (credit card, PayPal, crypto)
- Compression algorithms
- Route planning (fastest, shortest, cheapest)
- Validation strategies

**Key participants:** Strategy (interface), ConcreteStrategies (implement algorithms), Context (uses strategy)

**Real-world analogy:** Transportation to airport—you can drive, take taxi, bus, or bike. Each is a strategy for the same goal. You pick based on budget, time, and circumstances.

→ **Full details:** See [strategy.md](strategy.md)

---

## Template Method

**Intent:** Define the skeleton of an algorithm in a base class, letting subclasses override specific steps without changing the algorithm's structure.

**Problem it solves:** Several classes have similar algorithms with minor differences in some steps. Duplicating the overall structure in each class leads to code duplication.

**Use cases:**
- Data mining (same process, different formats: PDF, CSV, DOC)
- Test frameworks (setup → test → teardown)
- Build processes
- Document generation

**Key participants:** AbstractClass (defines template method and abstract steps), ConcreteClass (implements specific steps)

**Real-world analogy:** House building plan—same sequence (foundation → framing → roofing → finishing), but specific materials/techniques vary. The plan is the template; builders customize steps.

→ **Full details:** See [template-method.md](template-method.md)

---

## Visitor

**Intent:** Add new operations to existing object structures without modifying them. Separate algorithms from the objects on which they operate.

**Problem it solves:** You need to perform various unrelated operations on objects in a complex structure, but don't want to pollute their classes with these operations.

**Use cases:**
- Exporting object structures to different formats (XML, JSON, text)
- Compilers (syntax tree operations: type checking, optimization, code generation)
- Document processing
- Complex object structure traversal with operations

**Key participants:** Visitor (declares visit methods for each element type), ConcreteVisitor (implements operations), Element (accepts visitors), ConcreteElement, ObjectStructure (collection)

**Real-world analogy:** Insurance agent visiting homes—each home type (residential, commercial) accepts the visitor differently. The agent (visitor) performs the same categorized inspection regardless of building type.

**⚠️ Consideration:** Visitor requires knowing all element types upfront. Adding new element types requires updating all visitors.

→ **Full details:** See [visitor.md](visitor.md)
