---
name: domain-driven-design
description: "Apply Domain-Driven Design principles to analyze problem statements, improve code structure, and design maintainable systems. Use when Claude needs to: (1) Suggest domain models and data modeling approaches, (2) Review code for structural improvements (cohesion, coupling, extensibility), (3) Recommend DDD patterns (Entities, Value Objects, Aggregates, Services, Repositories), (4) Improve naming conventions using Ubiquitous Language, (5) Guide refactoring toward better design, (6) Analyze architecture for bounded contexts and strategic design, (7) Create high cohesion, loosely coupled codebases. Based on Eric Evans' Domain-Driven Design: Tackling Complexity in the Heart of Software."
---

# Domain-Driven Design Skill

Apply DDD principles to improve software design, suggest solutions, and create maintainable systems. This skill distills the full essence of Eric Evans' book into on-demand references — load only what the task needs.

## How to use this skill

1. **Always start at the map** → `references/INDEX.md` — pattern lookup table, per-category summaries, and usage scenarios.
2. **Need the process, not a definition?** → `references/WORKFLOWS.md` — step-by-step workflows (analyze a problem, review code, model data, naming, extensibility) and symptom→fix scenarios.
3. **Want a one-page cheat sheet?** → `references/ddd_quick_reference.md` — all patterns, code smells, fixes.
4. **Load the specific pattern file** for depth (see map below).

Each pattern reference gives: what it is, when to use it, benefits, a code example, and common mistakes.

## Reference map (load on demand)

| File | Covers | Reach for it when |
|---|---|---|
| `references/01_fundamentals.md` | Ubiquitous Language, Model-Driven Design, Knowledge Crunching, Deep Models, Modeling Out Loud, Documents & Diagrams, Letting the Bones Show | Starting fresh; modeling philosophy; team/language practices |
| `references/02_tactical_patterns.md` | Entity, Value Object, Aggregate, Repository, Service, Factory, Specification, Modules, Associations, Layered Architecture, Smart UI anti-pattern, paradigms & relational DBs | Implementing/structuring domain logic |
| `references/03_refactoring.md` | Supple design, Making Implicit Concepts Explicit, Declarative Design, Strategy/Composite as domain patterns, Analysis Patterns, refactoring-as-process, Angles of Attack | Improving design; hidden rules; *when/how* to refactor |
| `references/04_strategic_design.md` | Bounded Context, Continuous Integration, Context Mapping (Shared Kernel, ACL, Separate Ways, Open Host, Published Language), Distillation | Multiple teams/contexts; integration; distilling the core |
| `references/05_large_scale_structure.md` | Evolving Order, System Metaphor, Responsibility Layers, Knowledge Level, Pluggable Component Framework, Bringing the Strategy Together, Six Essentials | Organizing a very large system; setting project-wide strategy |
| `references/EXAMPLES.md` | Cargo Shipping system — all patterns combined, incl. "Pause for Refactoring" | Wanting an end-to-end worked example |
| `references/WORKFLOWS.md` | Application workflows + symptom→fix scenarios + output format | Applying the patterns to a concrete task |

**Total: ~90KB across 9 reference files** — the full essence of the ~320-page book, distilled and loaded only as needed.

## Source

Based on *Domain-Driven Design: Tackling Complexity in the Heart of Software* by Eric Evans (Addison-Wesley, 2003).
