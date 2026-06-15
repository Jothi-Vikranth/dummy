# DDD Application Workflows

How to *apply* the patterns. Load the pattern files (`01`–`05`) for definitions; use this file for the step-by-step process and recurring fixes.

## Core Workflow

### 1. Analyze a problem statement

1. **Identify the domain**: What business problem is being solved?
2. **Extract domain concepts**: Nouns become potential entities/value objects
3. **Identify behaviors**: Verbs indicate operations and services
4. **Find boundaries**: Distinct areas of responsibility → potential bounded contexts
5. **Suggest initial model**: Entities (identity), Value Objects (immutable descriptors), Aggregates (consistency boundaries), Services (operations not owned by an entity)

**Output**: Domain model sketch with entities, value objects, and relationships

### 2. Review code structure

1. **Identify current architecture**: Is domain logic in services or entities? Primitive obsession? Anemic model?
2. **Check for DDD patterns**: Aggregates have roots? One repository per aggregate? Value objects immutable? Entities identified correctly?
3. **Evaluate cohesion and coupling**: Related concepts grouped? Modules depend on abstractions? Boundaries clear?
4. **List specific improvements**: Extract value objects from primitives, move behavior into domain objects, define aggregate boundaries, apply supple design

**Output**: Prioritized list of structural improvements with before/after examples

### 3. Suggest data modeling

1. **Domain-first**: Model concepts before persistence; entities → tables; value objects embedded or separate; aggregates define transactional boundaries
2. **Database considerations**: Aggregate roots are entry points; foreign keys only to roots; eventual consistency between aggregates; keep the data model close to the object model (see `02_tactical_patterns.md` → Designing Objects for Relational Databases)
3. **Schema**: Table per identified entity; embedded columns for simple value objects; separate tables for complex ones; relationship tables respect aggregate boundaries

**Output**: Data model aligned with the domain model and DDD principles

### 4. Improve naming conventions

Apply Ubiquitous Language:
1. **Identify domain terms**: What do experts call these concepts?
2. **Replace technical jargon**: "Manager" → specific domain role
3. **Make intentions clear**: `calculate_total()` vs `calculate()`
4. **Use domain vocabulary**: classes `Order`/`Customer`/`ShippingPolicy`, methods `place_order()`/`cancel_order()`; avoid generic `Process`/`Handle`/`Manager`

**Output**: Renamed classes/methods with rationale grounded in the Ubiquitous Language

### 5. Create extensible systems

1. **Identify variation points**: Where will change occur?
2. **Apply patterns**: Strategy (interchangeable algorithms), Specification (business rules), Factory (complex creation), Repository (data-access abstraction)
3. **Design for change**: side-effect-free functions, intention-revealing interfaces, conceptual contours, standalone classes (see `03_refactoring.md`)

**Output**: Refactored design with explicit extension points

---

## Common Scenarios (symptom → fix)

### Anemic Domain Model
**Symptom**: Entities with only getters/setters; logic in services.
**Fix**: Move business logic into entities; entities validate their own state; services coordinate, not implement; rich objects protect invariants.

### Primitive Obsession
**Symptom**: String/int used for domain concepts (email, money, status).
**Fix**: Extract value objects (`Email`, `Money`, `OrderStatus`); encapsulate validation; make them immutable.

### God Service
**Symptom**: A service doing too much, with unclear responsibility.
**Fix**: Split by bounded context; align services with domain concepts; move entity operations onto entities; keep services focused and stateless.

### Unclear Boundaries
**Symptom**: Entities referencing each other everywhere; cascading updates.
**Fix**: Define aggregates with clear roots; external references only to roots; eventual consistency between aggregates.

---

## Output Format

When providing recommendations:
1. **Current State** — what's the problem?
2. **DDD Principle** — which principle applies?
3. **Recommended Change** — specific refactoring
4. **Code Example** — before/after snippets
5. **Benefits** — why this improves the design

Keep recommendations actionable and prioritized by impact.
