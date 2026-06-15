# Domain-Driven Design Pattern Reference

**Quick, actionable guidance for applying DDD patterns**

Each reference contains:
- What the pattern is
- When to use it
- Benefits
- Implementation examples
- Common mistakes

---

## Quick Pattern Lookup

| Pattern | Category | File |
|---------|----------|------|
| Ubiquitous Language | Fundamentals | `01_fundamentals.md` |
| Model-Driven Design | Fundamentals | `01_fundamentals.md` |
| Deep Models / Knowledge-Rich Design | Fundamentals | `01_fundamentals.md` |
| Modeling Out Loud / One Team One Language | Fundamentals | `01_fundamentals.md` |
| Documents & Diagrams / Letting the Bones Show | Fundamentals | `01_fundamentals.md` |
| Associations | Tactical | `02_tactical_patterns.md` |
| Smart UI "Anti-Pattern" | Tactical | `02_tactical_patterns.md` |
| Objects for Relational DBs / Mixing Paradigms | Tactical | `02_tactical_patterns.md` |
| Entity | Tactical | `02_tactical_patterns.md` |
| Value Object | Tactical | `02_tactical_patterns.md` |
| Aggregate | Tactical | `02_tactical_patterns.md` |
| Repository | Tactical | `02_tactical_patterns.md` |
| Domain Service | Tactical | `02_tactical_patterns.md` |
| Factory | Tactical | `02_tactical_patterns.md` |
| Specification | Tactical | `02_tactical_patterns.md` |
| Modules (Packages) | Tactical | `02_tactical_patterns.md` |
| Layered Architecture | Tactical | `02_tactical_patterns.md` |
| Intention-Revealing Interfaces | Refactoring | `03_refactoring.md` |
| Side-Effect-Free Functions | Refactoring | `03_refactoring.md` |
| Assertions | Refactoring | `03_refactoring.md` |
| Conceptual Contours | Refactoring | `03_refactoring.md` |
| Standalone Classes | Refactoring | `03_refactoring.md` |
| Closure of Operations | Refactoring | `03_refactoring.md` |
| Making Implicit Concepts Explicit | Refactoring | `03_refactoring.md` |
| Declarative Design | Refactoring | `03_refactoring.md` |
| Strategy / Composite (as domain patterns) | Refactoring | `03_refactoring.md` |
| Applying Analysis Patterns | Refactoring | `03_refactoring.md` |
| Refactoring Toward Deeper Insight (process) | Refactoring | `03_refactoring.md` |
| Angles of Attack | Refactoring | `03_refactoring.md` |
| Bounded Context | Strategic | `04_strategic_design.md` |
| Continuous Integration | Strategic | `04_strategic_design.md` |
| Context Map | Strategic | `04_strategic_design.md` |
| Anticorruption Layer | Strategic | `04_strategic_design.md` |
| Separate Ways | Strategic | `04_strategic_design.md` |
| Open Host Service | Strategic | `04_strategic_design.md` |
| Published Language | Strategic | `04_strategic_design.md` |
| Core Domain | Strategic | `04_strategic_design.md` |
| Highlighted Core / Cohesive Mechanism / Segregated Core / Abstract Core | Strategic | `04_strategic_design.md` |
| Large-Scale Structure / Evolving Order | Large-Scale | `05_large_scale_structure.md` |
| System Metaphor | Large-Scale | `05_large_scale_structure.md` |
| Responsibility Layers | Large-Scale | `05_large_scale_structure.md` |
| Knowledge Level | Large-Scale | `05_large_scale_structure.md` |
| Pluggable Component Framework | Large-Scale | `05_large_scale_structure.md` |
| Six Essentials / Who Sets the Strategy / Assessment First | Large-Scale | `05_large_scale_structure.md` |
| Cargo Shipping worked example | Example | `EXAMPLES.md` |

---

## References by Category

### 1. Fundamentals (`01_fundamentals.md`)
Core concepts for starting with DDD:
- **Ubiquitous Language** + **Modeling Out Loud** / **One Team One Language**: Shared vocabulary, spoken
- **Model-Driven Design** / **Modeling Paradigms**: Business logic in the domain model
- **Knowledge Crunching** / **Continuous Learning** / **Knowledge-Rich Design**: Collaborative, ongoing learning; rules made explicit
- **Deep Models**: Pierce past surface concepts
- **Hands-On Modelers**: Coders design the model
- **Documents & Diagrams** / **Letting the Bones Show**: Code carries detail; UI reflects the real model

**Use when**: Starting new project or establishing DDD practices

---

### 2. Tactical Patterns (`02_tactical_patterns.md`)
Building blocks for implementing domain models:
- **Entity**: Objects with identity
- **Value Object**: Immutable, defined by attributes
- **Aggregate**: Consistency boundaries
- **Repository**: Persistence abstraction
- **Domain Service**: Stateless operations
- **Factory**: Complex object creation
- **Specification**: Predicate Value Object for a business rule (validate / select / build-to-order)
- **Modules (Packages)**: Cohesive, meaningfully-named partitions of the model
- **Associations**: Constrain relationships (direction, qualifier, elimination)
- **Layered Architecture**: Separation of concerns
- **Smart UI "Anti-Pattern"**: When *not* to use DDD; conscious fork in the road
- **Mixing Paradigms** / **Objects for Relational DBs**: Non-object components

**Use when**: Implementing domain logic, structuring code

---

### 3. Refactoring & Supple Design (`03_refactoring.md`)
Patterns for flexible, maintainable code:
- **Intention-Revealing Interfaces**: Clear naming
- **Side-Effect-Free Functions**: Query/command separation
- **Assertions**: Explicit invariants
- **Conceptual Contours**: Natural boundaries
- **Standalone Classes**: Minimal dependencies
- **Closure of Operations**: Chainable operations
- **Making Implicit Concepts Explicit**: Model hidden Constraints and Processes
- **Declarative Design**: Combinable elements (e.g. Specifications with and/or/not)
- **Strategy & Composite**: GoF patterns used as domain patterns
- **Applying Analysis Patterns**: Reuse documented domain models as starting points
- **Refactoring Toward Deeper Insight** (process): When/how to pursue better models (exploration teams, timing, crisis as opportunity)
- **Angles of Attack**: Carve off subdomains; draw on established formalisms

**Use when**: Refactoring existing code, improving design quality

---

### 4. Strategic Design (`04_strategic_design.md`)
Managing complexity in large systems:
- **Bounded Context**: Model boundaries
- **Continuous Integration**: Keep one context internally sound
- **Context Map**: System-wide relationships
- **Relationship patterns**: Shared Kernel, Customer-Supplier, Conformist, Anticorruption Layer, **Separate Ways**, **Open Host Service**, **Published Language**
- **Core Domain**: Where to invest
- **Distillation**: Vision Statement, **Highlighted Core**, **Cohesive Mechanism**, **Segregated Core**, **Abstract Core**

**Use when**: Multiple teams, large systems, integration challenges

---

### 5. Large-Scale Structure & Strategy (`05_large_scale_structure.md`)
Organizing the whole system + deciding strategy (book Ch 16–17):
- **Large-Scale Structure** + **Evolving Order**: System-spanning organizing principle that must evolve, not be imposed up front
- **System Metaphor**, **Responsibility Layers**, **Knowledge Level**, **Pluggable Component Framework**
- **Bringing the Strategy Together**: combining structure + contexts + distillation, **Assessment First**, **Who Sets the Strategy**, **Six Essentials for Strategic Design Decision Making**

**Use when**: Very large systems, multiple teams, setting project-wide strategy

---

### Worked Example (`EXAMPLES.md`)
The **Cargo Shipping System** (book Ch 7) — how Entity, Value Object, Aggregate, Repository, Specification, Module, and Anticorruption Layer combine on one problem, including the pivotal "Pause for Refactoring."

**Use when**: You want a concrete, end-to-end demonstration of the patterns working together

---

### Application Workflows (`WORKFLOWS.md`)
The *process* of applying DDD: step-by-step workflows (analyze a problem, review code, model data, naming, extensibility), symptom→fix scenarios (anemic model, primitive obsession, god service, unclear boundaries), and the recommendation output format.

**Use when**: You're applying the patterns to a concrete task and want the procedure, not a definition

---

## Usage Scenarios

### Code Review Checklist
1. Check `02_tactical_patterns.md` for proper Entity/Value Object usage
2. Verify `03_refactoring.md` patterns (intention-revealing names, side-effect-free)
3. Confirm `01_fundamentals.md` ubiquitous language adherence

### Architecture Design
1. Start with `04_strategic_design.md` for bounded contexts
2. Apply `02_tactical_patterns.md` within each context
3. Use `01_fundamentals.md` for team collaboration approach

### Refactoring Legacy Code
1. Review `03_refactoring.md` for improvement patterns
2. Apply `02_tactical_patterns.md` to extract domain model
3. Consider `04_strategic_design.md` for large-scale organization

---

## Progressive Learning Path

**Beginner**: Start with `01_fundamentals.md` + `02_tactical_patterns.md`
**Intermediate**: Add `03_refactoring.md` for design improvement
**Advanced**: Master `04_strategic_design.md` for large systems
