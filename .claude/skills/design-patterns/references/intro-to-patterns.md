# Introduction to Patterns

Read this when someone asks *what a design pattern actually is*, how it differs from an algorithm or library, or why bother learning them.

## What's a design pattern?

A design pattern is a **typical solution to a commonly occurring problem** in software design — a pre-made blueprint you customize to your situation, **not** a specific piece of code you copy in.

- **Pattern vs. library/function:** you can copy a function; you can't copy a pattern. A pattern is a general concept you implement to fit your own program.
- **Pattern vs. algorithm:** an algorithm is a clear, fixed set of steps to reach a goal (a *recipe*). A pattern is a higher-level description of a solution (a *blueprint*) — the same pattern can produce different code in two programs.

## Anatomy of a pattern description

Most patterns are described formally so they can be reproduced across contexts. Typical sections:

- **Intent** — briefly states the problem and the solution.
- **Motivation** — explains the problem and the solution in more depth.
- **Structure** — the classes/parts and how they relate.
- **Code example** — in a popular language, to ground the idea.

Some catalogs add **applicability**, **implementation steps**, and **relations to other patterns**.

## Classification

Patterns differ in complexity, level of detail, and scale:

- **Idioms** — most basic, low-level; usually specific to one language.
- **Architectural patterns** — most universal, high-level; can shape the architecture of an entire application, in virtually any language.

By **intent / purpose**, this catalog uses three groups:

- **Creational** — object creation mechanisms that increase flexibility and reuse.
- **Structural** — how to assemble objects and classes into larger structures while keeping them flexible and efficient.
- **Behavioral** — effective communication and the assignment of responsibilities between objects.

## History

The concept comes from architect **Christopher Alexander** (*A Pattern Language*, describing a "language" of patterns for the built environment). Four authors — **Erich Gamma, John Vlissides, Ralph Johnson, Richard Helm** ("the Gang of Four") — applied it to programming in ***Design Patterns: Elements of Reusable Object-Oriented Software*** (1995), cataloging 23 patterns. Many more patterns have been discovered since, in OOP and beyond.

## Why learn patterns?

You can program for years without naming a single pattern (and implement some unknowingly). Two reasons to learn them anyway:

1. **A toolkit of tried-and-tested solutions** to common design problems — and even when you don't hit those exact problems, learning patterns trains you in object-oriented design principles.
2. **A common vocabulary** — "just use a Singleton for that" communicates a whole design instantly to teammates who know the name.
