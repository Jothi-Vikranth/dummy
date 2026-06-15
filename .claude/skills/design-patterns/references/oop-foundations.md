# OOP Foundations

The vocabulary the patterns are built on. Read this when a pattern discussion leans on terms like *abstraction*, *polymorphism*, or *aggregation* and you want the precise meaning.

## Basics: objects & classes

- A **class** is a blueprint that defines the structure for objects; an **object** is a concrete instance of a class.
- A class declares **fields** (data) and **methods** (behavior); together these are the **members** of the class.
- Data in an object's fields is its **state**; the object's methods define its **behavior**.

## Class hierarchies

- Common fields/methods can be pulled up into a **base class** (a **superclass**); its children are **subclasses**.
- Subclasses **inherit** state and behavior from the parent, defining only what differs (e.g. `Cat.meow()`, `Dog.bark()`).
- A pyramid of classes (`Organism → Animal → Cat`) is a **hierarchy**; a subclass inherits from every ancestor.
- Subclasses may **override** an inherited method to either fully replace or merely extend the default behavior.

## The four pillars of OOP

### Abstraction
A model of a real-world object limited to a specific context — representing the details relevant to that context with high accuracy and omitting the rest. The same `Airplane` is modeled differently in a flight simulator (physics) vs. a booking app (seat map).

### Encapsulation
Each object exposes an **interface** — a public part open to interaction with other objects — while hiding internal mechanics. (Turn the key; you don't wire the crankshaft.) An interface or abstract class lets unrelated concrete types be used interchangeably as long as the method signatures match.

### Inheritance
The ability to build new classes on top of existing ones; the main benefit is **code reuse**. Consequences:
- A subclass has the **same interface** as its parent — you can't hide an inherited method.
- You must implement all abstract methods, even ones that don't make sense for the subclass.
- A class usually extends only **one** superclass but may implement **several** interfaces at once.

### Polymorphism
The ability of a program to detect the real class of an object and call its implementation even when its real type is unknown in the current context. Think of it as an object "pretending" to be a supertype:

```
bag = [new Cat(), new Dog()];
foreach (Animal a : bag)
    a.makeSound()   // Meow!  Woof!
```

## Relations between objects

UML describes relations between **classes**, even though a single "block" may stand for many runtime objects.

| Relation | Meaning | UML notation |
|----------|---------|--------------|
| **Association** | One object uses or interacts with another (often a field); the link is always there. Can be bi-directional. | Simple arrow (arrow at each end if bi-directional) |
| **Dependency** | Weaker variant of association — no permanent link. Typically: accepts another object as a parameter, instantiates, or uses it. A dependency exists if changing one class forces changes in the other. | Dashed arrow |
| **Aggregation** | One object **contains a reference** to another but does **not** control its lifecycle; the component can outlive the container and be shared. | Line with **empty** diamond at the container |
| **Composition** | "Whole–part" where the component can **only** exist as part of the container (container controls its lifecycle). | Line with **filled** diamond at the container |

Mnemonic: inheritance/implementation is **"is a"**; composition/aggregation is **"has a"**.
