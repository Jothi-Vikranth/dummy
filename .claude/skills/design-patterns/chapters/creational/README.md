# Creational Patterns

Creational patterns provide object creation mechanisms that increase flexibility and reuse of existing code. They abstract the instantiation process, making systems independent of how objects are created, composed, and represented.

## Table of Contents

1. [Factory Method](#factory-method)
2. [Abstract Factory](#abstract-factory)
3. [Builder](#builder)
4. [Prototype](#prototype)
5. [Singleton](#singleton)

---

## Factory Method

**Intent:** Define an interface for creating objects, but let subclasses decide which class to instantiate.

**Problem it solves:** Your code needs to create objects but shouldn't depend on their concrete classes. Adding new product types shouldn't require modifying existing code.

**Use cases:**
- When you don't know beforehand exact types of objects your code will work with
- When you want to let users extend your library/framework components
- When you want to reuse existing objects instead of rebuilding them each time

**Key participants:** Creator (declares factory method), ConcreteCreator (overrides factory method), Product (interface), ConcreteProduct (implements Product)

**Real-world analogy:** A logistics company uses trucks for land delivery but needs to add sea logistics. Instead of rewriting code, create a `Transport` interface with `Truck` and `Ship` implementations.

→ **Full details:** See [factory-method.md](factory-method.md)

---

## Abstract Factory

**Intent:** Create families of related objects without specifying their concrete classes.

**Problem it solves:** You need to create multiple related products (like UI elements) that must work together, and you want to ensure products from different families aren't mixed.

**Use cases:**
- When code needs to work with various families of related products
- Cross-platform UI toolkits (Windows/Mac/Linux widgets)
- Database access layers (MySQL/PostgreSQL/Oracle)

**Key participants:** AbstractFactory (declares creation methods), ConcreteFactory (implements creation), AbstractProduct (interface), ConcreteProduct

**Real-world analogy:** Furniture store with Modern, Victorian, and ArtDeco collections. Each collection has matching Chair, Sofa, and Table—you shouldn't mix Victorian chair with Modern sofa.

→ **Full details:** See [abstract-factory.md](abstract-factory.md)

---

## Builder

**Intent:** Construct complex objects step by step, allowing different representations using the same construction process.

**Problem it solves:** You have a complex object that requires laborious step-by-step initialization with many parameters. The constructor becomes monstrous with dozens of parameters.

**Use cases:**
- When object creation involves many optional parameters
- When you want to create different representations of a product
- Building composite objects (like parse trees, complex documents)

**Key participants:** Builder (declares construction steps), ConcreteBuilder (implements steps), Director (defines construction order), Product (complex object)

**Real-world analogy:** Building a house: same construction process can produce different houses (wooden, brick, castle) using different builders while following the same blueprint steps.

→ **Full details:** See [builder.md](builder.md)

---

## Prototype

**Intent:** Create new objects by copying existing ones without coupling code to their classes.

**Problem it solves:** You need to copy an object, but some fields may be private or the object's class is unknown (you only know its interface).

**Use cases:**
- When copying objects should be independent of their concrete classes
- When you want to reduce subclasses that only differ in initialization
- When object creation is expensive (caching/cloning is cheaper)

**Key participants:** Prototype (declares clone interface), ConcretePrototype (implements cloning), Client (creates new object by asking prototype to clone)

**Real-world analogy:** Cell division—instead of creating a cell from scratch, an existing cell creates an identical copy of itself.

→ **Full details:** See [prototype.md](prototype.md)

---

## Singleton

**Intent:** Ensure a class has only one instance and provide a global access point to it.

**Problem it solves:** You need exactly one instance of a class (database connection, file manager, logger) and want to prevent accidental creation of multiple instances.

**Use cases:**
- Database connections
- Configuration managers
- Logging services
- Caching
- Thread pools

**Key participants:** Singleton class with private constructor and static getInstance() method

**Real-world analogy:** A government is a singleton—a country has only one official government, and "The Government of X" is a global access point.

**⚠️ Caution:** Often considered an anti-pattern. Makes unit testing difficult, violates Single Responsibility Principle. Consider dependency injection instead.

→ **Full details:** See [singleton.md](singleton.md)
