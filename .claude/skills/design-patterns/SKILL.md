---
name: design-patterns
description: "Gang of Four (GoF) design patterns plus the OOP design principles behind them. Covers all 23 classic patterns by category (Creational, Structural, Behavioral) and the foundational principles: SOLID, encapsulate what varies, program to an interface, favor composition over inheritance. Use when implementing or choosing a pattern (Factory, Singleton, Observer, Strategy, etc.); when refactoring or restructuring code; when reviewing code or asking for good/clean coding practices; or when discussing SOLID, coupling, cohesion, extensibility, or object-oriented design."
---

# Design Patterns Skill

Quick reference for the 23 Gang of Four design patterns with progressive disclosure.

## Pattern Categories

Design patterns are grouped into three categories based on their purpose:

| Category | Purpose | Patterns |
|----------|---------|----------|
| **Creational** | Object creation mechanisms | Factory Method, Abstract Factory, Builder, Prototype, Singleton |
| **Structural** | Object composition & relationships | Adapter, Bridge, Composite, Decorator, Facade, Flyweight, Proxy |
| **Behavioral** | Object communication & responsibility | Chain of Responsibility, Command, Iterator, Mediator, Memento, Observer, State, Strategy, Template Method, Visitor |

## How to Use This Skill

1. **Identify the category** - Determine if the problem relates to object creation, composition, or communication
2. **Browse the category chapter** - Read `chapters/<category>/README.md` for pattern summaries and use cases
3. **Dive into a specific pattern** - Open `chapters/<category>/<pattern>.md` for full implementation details
4. **Combining patterns?** - See [EXAMPLES.md](EXAMPLES.md) for end-to-end scenarios that wire several patterns together

## Foundations & Principles

Patterns are applications of deeper design principles — load these when justifying a refactor, reviewing a design, or deciding whether a pattern is even warranted:

- **Why patterns work / when to apply them** → See [references/principles.md](references/principles.md) — Encapsulate What Varies, Program to an Interface, Favor Composition Over Inheritance, and the five SOLID principles.
- **What a design pattern *is*** (vs. an algorithm or library), classification, history → See [references/intro-to-patterns.md](references/intro-to-patterns.md)
- **OOP vocabulary** the patterns lean on (4 pillars, association/aggregation/composition/dependency) → See [references/oop-foundations.md](references/oop-foundations.md)

## Category Chapters

- **Creating objects flexibly?** → See [chapters/creational/README.md](chapters/creational/README.md) (5 patterns)
- **Composing objects/classes?** → See [chapters/structural/README.md](chapters/structural/README.md) (7 patterns)
- **Managing object interactions?** → See [chapters/behavioral/README.md](chapters/behavioral/README.md) (10 patterns)
- **Worked, multi-pattern examples** → See [EXAMPLES.md](EXAMPLES.md)

## Quick Pattern Finder

| Problem | Recommended Pattern | Category |
|---------|---------------------|----------|
| Create objects without specifying exact class | Factory Method | Creational |
| Create families of related objects | Abstract Factory | Creational |
| Construct complex objects step-by-step | Builder | Creational |
| Clone existing objects | Prototype | Creational |
| Ensure single instance | Singleton | Creational |
| Make incompatible interfaces work together | Adapter | Structural |
| Separate abstraction from implementation | Bridge | Structural |
| Treat individual and composite objects uniformly | Composite | Structural |
| Add behavior dynamically | Decorator | Structural |
| Simplify complex subsystem | Facade | Structural |
| Share common state efficiently | Flyweight | Structural |
| Control access to an object | Proxy | Structural |
| Pass request along handler chain | Chain of Responsibility | Behavioral |
| Encapsulate request as object | Command | Behavioral |
| Access collection elements sequentially | Iterator | Behavioral |
| Centralize complex communications | Mediator | Behavioral |
| Capture and restore object state | Memento | Behavioral |
| Notify dependents of state changes | Observer | Behavioral |
| Alter behavior when state changes | State | Behavioral |
| Define interchangeable algorithms | Strategy | Behavioral |
| Define algorithm skeleton with steps | Template Method | Behavioral |
| Add operations without changing classes | Visitor | Behavioral |

## Source

The 23 patterns are the classic Gang of Four set. The foundations and principles references are based on *Dive Into Design Patterns* by Alexander Shvets (Refactoring.Guru).
