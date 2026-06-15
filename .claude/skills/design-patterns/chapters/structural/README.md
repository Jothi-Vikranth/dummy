# Structural Patterns

Structural patterns explain how to assemble objects and classes into larger structures while keeping these structures flexible and efficient. They use inheritance and composition to create new functionality.

## Table of Contents

1. [Adapter](#adapter)
2. [Bridge](#bridge)
3. [Composite](#composite)
4. [Decorator](#decorator)
5. [Facade](#facade)
6. [Flyweight](#flyweight)
7. [Proxy](#proxy)

---

## Adapter

**Intent:** Allow objects with incompatible interfaces to collaborate by wrapping one object to make it compatible with another.

**Problem it solves:** You have existing code that works with a specific interface, but you need to use a class with an incompatible interface without modifying either.

**Use cases:**
- Integrating legacy code with new systems
- Using third-party libraries with different interfaces
- Making unrelated classes work together

**Key participants:** Target (interface client expects), Adapter (converts Adaptee interface to Target), Adaptee (existing interface needing adaptation), Client

**Real-world analogy:** Power plug adapters—a US laptop charger can't fit European outlets directly, so you use an adapter to bridge the incompatibility.

→ **Full details:** See [adapter.md](adapter.md)

---

## Bridge

**Intent:** Split a large class or set of closely related classes into two separate hierarchies—abstraction and implementation—which can be developed independently.

**Problem it solves:** You have a class explosion when trying to extend a class in multiple independent dimensions (e.g., Shape × Color combinations).

**Use cases:**
- When you need to extend a class in several orthogonal dimensions
- When you want to switch implementations at runtime
- Cross-platform applications (same abstraction, different platform implementations)

**Key participants:** Abstraction (high-level control), Implementation (declares interface for implementations), ConcreteImplementation, RefinedAbstraction

**Real-world analogy:** Remote control (abstraction) and TV (implementation)—any remote can control any TV because they communicate through a common interface.

→ **Full details:** See [bridge.md](bridge.md)

---

## Composite

**Intent:** Compose objects into tree structures to represent part-whole hierarchies. Let clients treat individual objects and compositions uniformly.

**Problem it solves:** You need to work with tree-like object structures where clients should treat simple and complex elements uniformly.

**Use cases:**
- File system hierarchies (files and folders)
- UI component trees (containers with nested elements)
- Organization structures (departments with employees)
- Graphics (shapes containing other shapes)

**Key participants:** Component (common interface), Leaf (basic element, no children), Composite (container that can have children), Client

**Real-world analogy:** Military hierarchy—a general gives orders to divisions, divisions pass to brigades, brigades to platoons, down to individual soldiers. The order propagates through the tree.

→ **Full details:** See [composite.md](composite.md)

---

## Decorator

**Intent:** Attach new behaviors to objects dynamically by wrapping them in objects containing the new behaviors.

**Problem it solves:** You need to add responsibilities to objects dynamically without affecting other objects. Inheritance creates too many subclass combinations.

**Use cases:**
- Adding features to objects at runtime
- When extension by subclassing is impractical (too many combinations)
- I/O streams (buffered, encrypted, compressed wrappers)
- UI component styling

**Key participants:** Component (interface), ConcreteComponent (object to decorate), Decorator (wraps component), ConcreteDecorator (adds behavior)

**Real-world analogy:** Wearing clothes—you layer a shirt, sweater, and jacket. Each layer adds behavior (warmth) while you remain "you" underneath.

→ **Full details:** See [decorator.md](decorator.md)

---

## Facade

**Intent:** Provide a simplified interface to a complex subsystem of classes, library, or framework.

**Problem it solves:** Your code needs to work with a complex library/framework with many moving parts. You want to hide the complexity behind a simple interface.

**Use cases:**
- Simplifying complex libraries or APIs
- Layered architecture (each layer is a facade to the one below)
- Legacy system integration
- Video conversion, payment processing, order fulfillment systems

**Key participants:** Facade (convenient interface to subsystem), Subsystem classes (implement functionality), Client (uses facade instead of subsystem directly)

**Real-world analogy:** Phone ordering—you call one number (facade) that connects you to shipping, payment, and inventory systems behind the scenes.

→ **Full details:** See [facade.md](facade.md)

---

## Flyweight

**Intent:** Share common parts of object state among multiple objects to fit more objects into available memory.

**Problem it solves:** You need to create a huge number of similar objects that would consume all available memory.

**Use cases:**
- Text editors (character rendering—millions of characters, few unique glyphs)
- Game development (particles, bullets, trees in forests)
- Caching immutable objects

**Key participants:** Flyweight (shared state), FlyweightFactory (creates/manages flyweights), Context (contains extrinsic state), Client

**Intrinsic vs Extrinsic state:**
- **Intrinsic:** State that's constant and shared (character glyph, tree texture)
- **Extrinsic:** State that varies per context (character position, tree coordinates)

**Real-world analogy:** DNA—instead of storing complete biological information in each cell, cells share DNA "blueprints" and only store unique contextual data.

→ **Full details:** See [flyweight.md](flyweight.md)

---

## Proxy

**Intent:** Provide a substitute or placeholder for another object to control access to it.

**Problem it solves:** You need to perform something before or after the primary logic of an object without changing the object itself.

**Use cases:**
- **Lazy initialization (Virtual Proxy):** Defer expensive object creation until needed
- **Access control (Protection Proxy):** Check permissions before forwarding requests
- **Remote service (Remote Proxy):** Local representative for remote object
- **Logging (Logging Proxy):** Log requests before passing to real service
- **Caching (Caching Proxy):** Cache results of expensive operations

**Key participants:** ServiceInterface (common interface), Service (real object), Proxy (controls access to Service), Client

**Real-world analogy:** Credit card is a proxy for a bank account—same interface (payment), but adds security, logging, and doesn't require carrying cash.

→ **Full details:** See [proxy.md](proxy.md)
