---
name: refactoring-techniques
description: Catalog of 66 refactoring techniques in six families (Composing Methods, Moving Features between Objects, Organizing Data, Simplifying Conditional Expressions, Simplifying Method Calls, Dealing with Generalization), each with problem, solution, step-by-step mechanics, and payoff. Use when restructuring or cleaning up code without changing behavior, when applying the fix for a code smell, when a method/class/conditional/hierarchy needs reshaping, or when the user mentions refactoring, "extract this", "inline that", "pull up/push down", or names a specific technique.
---

# Refactoring Techniques

A *refactoring* is a small, behavior-preserving transformation of code. Each technique here has a clear trigger (the problem), the change to make (the solution), numbered mechanics (how to), and the benefit (payoff). Apply them one at a time, keeping tests green between steps.

## How to use this skill

1. **Locate the family** from the symptom (table below) and open its `chapters/<family>/README.md` index.
2. **Pick the technique** from that index by matching your situation.
3. **Open the technique file** for the full Problem / Solution / Why / How to / Payoff.
4. **Apply one technique at a time**, verifying behavior is unchanged before the next.

## The six families

| Family | What it reshapes | Index |
| --- | --- | --- |
| **Composing Methods** | Method bodies and local variables | `chapters/composing-methods/README.md` |
| **Moving Features between Objects** | Where behavior and data live across classes | `chapters/moving-features/README.md` |
| **Organizing Data** | Data representation and class associations | `chapters/organizing-data/README.md` |
| **Simplifying Conditional Expressions** | Branching and conditional logic | `chapters/simplifying-conditionals/README.md` |
| **Simplifying Method Calls** | Method signatures and interfaces | `chapters/simplifying-method-calls/README.md` |
| **Dealing with Generalization** | Inheritance hierarchies and abstraction | `chapters/dealing-with-generalization/README.md` |

## Quick symptom → technique index

- Method too long / fragment wants a name → **Extract Method** (Composing Methods)
- Trivial method body adds no value → **Inline Method** (Composing Methods)
- Expression hard to read → **Extract Variable** (Composing Methods)
- Temp reused for several things → **Split Temporary Variable** (Composing Methods)
- Long tangled method with many locals → **Replace Method with Method Object** (Composing Methods)
- Method uses another class's data more than its own → **Move Method** (Moving Features)
- Class doing too much → **Extract Class**; class doing too little → **Inline Class** (Moving Features)
- Client reaches through one object to another → **Hide Delegate** (Moving Features)
- Can't change a library class you need a method on → **Introduce Foreign Method / Local Extension** (Moving Features)
- Primitive standing in for a concept → **Replace Data Value with Object** (Organizing Data)
- Type code controlling behavior → **Replace Type Code with Subclasses / State-Strategy** (Organizing Data)
- Unexplained literal in code → **Replace Magic Number with Symbolic Constant** (Organizing Data)
- Field exposed directly / collection handed out raw → **Encapsulate Field / Collection** (Organizing Data)
- Repeated `&&`/`||` checks with same result → **Consolidate Conditional Expression** (Simplifying Conditionals)
- Big conditional hard to read → **Decompose Conditional** (Simplifying Conditionals)
- Conditional picks behavior by type → **Replace Conditional with Polymorphism** (Simplifying Conditionals)
- Deeply nested `if`/`else` → **Replace Nested Conditional with Guard Clauses** (Simplifying Conditionals)
- Repeated null checks → **Introduce Null Object** (Simplifying Conditionals)
- Method name doesn't reveal intent → **Rename Method** (Simplifying Method Calls)
- Several primitive params travel together → **Introduce Parameter Object / Preserve Whole Object** (Simplifying Method Calls)
- One method does many things via a flag param → **Replace Parameter with Explicit Methods** (Simplifying Method Calls)
- Method both returns a value and changes state → **Separate Query from Modifier** (Simplifying Method Calls)
- Error codes returned from methods → **Replace Error Code with Exception** (Simplifying Method Calls)
- Same field/method in all subclasses → **Pull Up Field / Method** (Dealing with Generalization)
- Feature used by only some subclasses → **Push Down Field / Method** (Dealing with Generalization)
- Subclasses share an algorithm skeleton → **Form Template Method** (Dealing with Generalization)
- Inheritance used only to reuse, not for "is-a" → **Replace Inheritance with Delegation** (Dealing with Generalization)

## Related skills

- **code-smells** — the symptoms that tell you *which* refactoring to reach for; each smell lists its treatments from this catalog.
- **design-patterns** — many refactorings converge on a GoF pattern (State, Strategy, Factory Method, Null Object, Template Method).
- **domain-driven-design** — cohesion/coupling framing for the same moves at the model level.

## Source

Based on the Refactoring techniques catalog at refactoring.guru/refactoring/techniques, itself derived from Martin Fowler & Kent Beck, *Refactoring: Improving the Design of Existing Code*. Individual technique pages: `refactoring.guru/<technique-name>`.
