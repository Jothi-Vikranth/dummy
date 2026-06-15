# Domain-Driven Design Quick Reference

## Strategic Design Patterns

### Bounded Context
- A specific responsibility boundary with explicit interfaces
- Contains a unified model with consistent terminology
- Teams own their bounded contexts
- Use Context Mapping to define relationships between contexts

### Context Mapping Patterns
- **Shared Kernel**: Shared subset of the model between teams
- **Customer-Supplier**: Downstream depends on upstream
- **Conformist**: Downstream conforms to upstream model
- **Anticorruption Layer**: Translation layer to protect domain model
- **Separate Ways**: No connection between contexts; each stays simple
- **Open Host Service**: Published protocol for accessing functionality
- **Published Language**: Well-documented shared language for integration

### Continuous Integration
- Keeps a single Bounded Context internally consistent
- Merge/build/test frequently + relentlessly exercise the Ubiquitous Language
- Essential only *within* a context, not across context boundaries

### Large-Scale Structure (see `05_large_scale_structure.md`)
- System-spanning organizing principle; **optional**, and must *evolve* (Evolving Order) — never imposed up front
- **System Metaphor**, **Responsibility Layers** (e.g. Potential/Operation/Decision-Support/Policy), **Knowledge Level**, **Pluggable Component Framework**
- "Less is more" — an ill-fitting structure is worse than none
- **Six Essentials**: reach the whole team; absorb feedback; allow evolution; don't siphon all talent to architecture; minimalism + humility; objects are specialists, developers are generalists

### Ubiquitous Language
- Common language shared by developers and domain experts
- Used in code, conversations, and documentation
- Evolves with deeper insight into the domain
- Class names, method names should reflect the language

## Tactical Design Patterns

### Entity
- Object defined by identity, not attributes
- Identity remains constant through lifecycle
- Mutable state
- Example: User, Order, Account

### Value Object
- Defined by attributes, not identity
- Immutable
- Interchangeable if attributes match
- Example: Money, Address, DateRange

### Aggregate
- Cluster of objects treated as a unit
- Has a root Entity (Aggregate Root)
- External objects can only reference the root
- Enforces invariants within the boundary
- Transactional consistency boundary

### Repository
- Provides collection-like interface for Aggregates
- Encapsulates persistence mechanism
- Returns reconstituted objects
- One repository per Aggregate type

### Factory
- Encapsulates complex object creation
- Used when construction is complex or requires invariant checking
- Maintains encapsulation of domain objects

### Domain Service
- Operation that doesn't belong to an Entity or Value Object
- Stateless
- Defined in terms of domain concepts
- Example: TransferService, PricingService

### Specification
- Predicate-like Value Object that tests whether a candidate satisfies a rule
- One concept, three uses: validation, selection/querying, building to order
- Combine with and/or/not (Declarative Design)
- Keeps the business rule in the domain layer
- Example: DelinquentInvoiceSpecification, ContainerSpecification

### Modules (Packages)
- Meaningfully-named partitions of the model; names join the Ubiquitous Language
- Low coupling between, high cohesion within — chosen by *concept*, not technical tier
- "If the model is a story, modules are its chapters"

### Associations
- Constrain relationships: impose a traversal direction, add a qualifier, or eliminate
- Avoid undirected bidirectional many-to-many — capture which direction matters

### Smart UI "Anti-Pattern"
- Logic-in-the-UI; *not* DDD — a conscious, mutually-exclusive fork for simple/short projects
- Choose it deliberately with 4GL tools; no graceful path to richer behavior later

### Domain Event
- Something that happened in the domain that domain experts care about
- Immutable
- Named in past tense
- Example: OrderPlaced, PaymentReceived

## Design Principles

### Layered Architecture
- **User Interface**: Presentation logic
- **Application Layer**: Orchestrates use cases
- **Domain Layer**: Business logic and rules
- **Infrastructure Layer**: Technical capabilities

### Supple Design
- **Intention-Revealing Interfaces**: Names express purpose
- **Side-Effect-Free Functions**: Query methods don't modify state
- **Assertions**: Make invariants explicit
- **Conceptual Contours**: Break responsibilities at natural boundaries
- **Standalone Classes**: Minimize dependencies
- **Closure of Operations**: Return same type as input when possible

### High Cohesion, Loose Coupling
- Keep related concepts together
- Minimize dependencies between modules
- Use interfaces to decouple concrete implementations

## Code Improvement Guidelines

### Naming Conventions
- Use Ubiquitous Language consistently
- Entity names: OrderLine, Customer, Account
- Value Object names: Money, Address, EmailAddress
- Service names: Verb + noun pattern (CalculateShippingCost)
- Repository names: EntityNameRepository (CustomerRepository)

### Structure Guidelines
- Entities in `/domain/entities`
- Value Objects in `/domain/valueobjects`
- Aggregates define boundaries clearly
- Services in `/domain/services`
- Repositories in `/infrastructure/repositories`
- Domain events in `/domain/events`

### Refactoring Patterns
- **Extract Value Object**: Replace primitives with domain concepts
- **Extract Service**: Move stateless operations to services
- **Create Aggregate**: Group related entities under a root
- **Introduce Domain Event**: Make state changes explicit
- **Add Specification**: Encapsulate selection criteria

## Common Code Smells to Address

### Anemic Domain Model
- Entities with only getters/setters
- Business logic in services instead of entities
- **Fix**: Move behavior into entities and value objects

### Feature Envy
- Method uses more data from another class
- **Fix**: Move method to the class whose data it uses

### Primitive Obsession
- Using strings, ints for domain concepts
- **Fix**: Create Value Objects (Money, Email, OrderStatus)

### Large Aggregate
- Aggregate with too many entities
- **Fix**: Split into multiple aggregates with clear boundaries

### God Service
- Service doing too much
- **Fix**: Break into focused services aligned with bounded contexts
