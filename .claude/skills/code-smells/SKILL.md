---
name: code-smells
description: Catalog of 22 code smells in five families (Bloaters, OO Abusers, Change Preventers, Dispensables, Couplers) with the refactorings that treat each one. Use when reviewing code for quality issues, when a method/class feels too big or tangled, when deciding which refactoring to apply, or when the user mentions code smells, "this code smells", refactoring opportunities, or technical debt.
---

# Code Smells

A code smell is a surface indication that usually corresponds to a deeper problem. Smells are not bugs — the code works — but they signal weaknesses that slow development and raise the risk of bugs later. Treat a smell by applying the right *refactoring* (a behavior-preserving transformation).

## How to use this skill

1. **Identify the family** from the symptom (table below), then open the matching chapter.
2. **Match the specific smell** by its Signs and Symptoms.
3. **Apply a Treatment** — each smell lists the concrete refactorings that resolve it.
4. **Check "When to Ignore"** before acting — some smells are justified in context.

## The five families

| Family | Core problem | Chapter |
| --- | --- | --- |
| **Bloaters** | Code/methods/classes grown to unwieldy size | `chapters/bloaters.md` |
| **Object-Orientation Abusers** | Incomplete or wrong use of OO features | `chapters/oo-abusers.md` |
| **Change Preventers** | One change forces many edits elsewhere | `chapters/change-preventers.md` |
| **Dispensables** | Pointless things whose removal cleans the code | `chapters/dispensables.md` |
| **Couplers** | Excessive coupling (or excessive delegation) | `chapters/couplers.md` |

## Quick symptom → smell index

- Method too long → **Long Method** (Bloaters)
- Class with too many fields/methods → **Large Class** (Bloaters)
- Primitives standing in for small objects/type codes → **Primitive Obsession** (Bloaters)
- More than 3–4 parameters → **Long Parameter List** (Bloaters)
- Same group of variables recurring → **Data Clumps** (Bloaters)
- Complex `switch`/`if` chains → **Switch Statements** (OO Abusers)
- Fields used only sometimes, otherwise empty → **Temporary Field** (OO Abusers)
- Subclass uses little of its parent → **Refused Bequest** (OO Abusers)
- Two classes do the same thing, different names → **Alternative Classes with Different Interfaces** (OO Abusers)
- Changing a class touches many unrelated methods → **Divergent Change** (Change Preventers)
- One change ripples across many classes → **Shotgun Surgery** (Change Preventers)
- New subclass here forces a new subclass there → **Parallel Inheritance Hierarchies** (Change Preventers)
- Explanatory comments masking unclear code → **Comments** (Dispensables)
- Near-identical code fragments → **Duplicate Code** (Dispensables)
- Class that does too little to justify itself → **Lazy Class** (Dispensables)
- Class is just fields + getters/setters → **Data Class** (Dispensables)
- Unused variable/method/class → **Dead Code** (Dispensables)
- Code built "just in case" for future use → **Speculative Generality** (Dispensables)
- Method more interested in another object's data → **Feature Envy** (Couplers)
- Classes digging into each other's internals → **Inappropriate Intimacy** (Couplers)
- Long call chains `a.b().c().d()` → **Message Chains** (Couplers)
- Class that only delegates → **Middle Man** (Couplers)
- A read-only library missing features you need → **Incomplete Library Class** (Couplers)

## Related skills

- **design-patterns** — many treatments end in a GoF pattern (Strategy, State, Factory, Null Object, Proxy, Decorator).
- **domain-driven-design** — cohesion/coupling framing for the same problems at the model level.

## Source

Based on the Refactoring code-smells catalog at refactoring.guru/refactoring/smells, itself derived from Martin Fowler & Kent Beck, *Refactoring: Improving the Design of Existing Code*. Individual smell pages: `refactoring.guru/smells/<smell-name>`.
