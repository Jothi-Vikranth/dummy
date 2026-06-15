# Part II: Tactical Design Patterns

## Entity

**What it is**: Object defined by continuous identity, not attributes. Identity persists through lifecycle.

**When to use**: 
- Object needs to be tracked individually
- Object changes over time but remains "the same thing"
- Need to distinguish between two objects with identical attributes

**Benefits**:
- Clear identity semantics
- Can track changes over time
- Natural mapping to database tables with primary keys

**Implementation**:
```python
class Order:
    def __init__(self, order_id: OrderId):
        self.id = order_id  # Identity
        self.items = []
        self.status = OrderStatus.PENDING
    
    def add_item(self, item):
        self.items.append(item)
    
    def __eq__(self, other):
        return isinstance(other, Order) and self.id == other.id
```

**Key rules**:
- Identity defined in constructor
- Equality based on identity only
- Can be mutable

---

## Value Object

**What it is**: Object defined entirely by its attributes. No identity. Interchangeable if attributes match.

**When to use**:
- Measuring, describing, or quantifying something
- No need to track changes over time
- Equality based on attributes

**Benefits**:
- Immutable → thread-safe, easier to reason about
- No identity management overhead
- Can be shared/cached safely
- Encapsulates validation logic

**Implementation**:
```python
@dataclass(frozen=True)
class Money:
    amount: Decimal
    currency: str
    
    def __post_init__(self):
        if self.amount < 0:
            raise ValueError("Amount cannot be negative")
    
    def add(self, other: 'Money') -> 'Money':
        if self.currency != other.currency:
            raise ValueError("Cannot add different currencies")
        return Money(self.amount + other.amount, self.currency)
```

**Key rules**:
- Immutable (all modifications create new instances)
- Equality based on all attributes
- No identity field

**Common examples**: Money, DateRange, Address, Email, PhoneNumber

---

## Aggregate

**What it is**: Cluster of entities and value objects with a root entity. Boundary for consistency and transactions.

**When to use**:
- Multiple objects must be consistent together
- Need transactional boundary
- Want to protect invariants across multiple objects

**Benefits**:
- Clear consistency boundaries
- Reduced coupling (external refs only to root)
- Easier to maintain invariants
- Natural transaction scope

**Implementation**:
```python
class Order:  # Aggregate Root
    def __init__(self, order_id: OrderId, customer_id: CustomerId):
        self.id = order_id
        self.customer_id = customer_id
        self._items: List[OrderItem] = []  # Internal entities
        self.status = OrderStatus.PENDING
    
    def add_item(self, product_id, quantity, price):
        # Root enforces invariants
        if self.status != OrderStatus.PENDING:
            raise InvalidOperationError("Cannot modify non-pending order")
        
        item = OrderItem(product_id, quantity, price)
        self._items.append(item)
    
    @property
    def total(self) -> Money:
        return sum(item.subtotal for item in self._items)
```

**Key rules**:
- One entity is the root
- External objects only reference root by ID
- Root enforces all invariants
- Delete root = delete entire aggregate
- One repository per aggregate

**Common mistake**: Making aggregates too large (include only what needs same-transaction consistency)

---

## Repository

**What it is**: Collection-like interface for accessing aggregates. Encapsulates persistence.

**When to use**: Every aggregate needs one repository.

**Benefits**:
- Decouples domain from persistence
- Provides collection abstraction
- Enables testing with in-memory implementations
- Centralizes querying logic

**Implementation**:
```python
class OrderRepository(ABC):
    @abstractmethod
    def find_by_id(self, order_id: OrderId) -> Optional[Order]:
        pass
    
    @abstractmethod
    def save(self, order: Order) -> None:
        pass
    
    @abstractmethod
    def find_by_customer(self, customer_id: CustomerId) -> List[Order]:
        pass

# Infrastructure implementation
class SqlOrderRepository(OrderRepository):
    def save(self, order: Order) -> None:
        # SQL details here
        pass
```

**Key rules**:
- One repository per aggregate root
- Return fully reconstituted objects
- Methods use domain language
- Queries return aggregates, not DTOs

---

## Domain Service

**What it is**: Stateless operation that doesn't naturally belong to an entity or value object.

**When to use**:
- Operation involves multiple aggregates
- Operation is a significant domain concept
- Logic doesn't fit naturally in any entity

**Benefits**:
- Keeps entities focused
- Makes domain operations explicit
- Stateless = easier to test

**Implementation**:
```python
class TransferService:
    def __init__(self, account_repo: AccountRepository):
        self.account_repo = account_repo
    
    def transfer(self, from_id: AccountId, to_id: AccountId, amount: Money):
        from_account = self.account_repo.find_by_id(from_id)
        to_account = self.account_repo.find_by_id(to_id)
        
        from_account.withdraw(amount)  # Entity handles its logic
        to_account.deposit(amount)
        
        self.account_repo.save(from_account)
        self.account_repo.save(to_account)
```

**Key rules**:
- Named with verb (TransferService, PricingService)
- Stateless
- Coordinates entities, doesn't implement their logic
- Defined in terms of domain concepts

**Anti-pattern**: Using services for everything (leads to anemic domain model)

---

## Factory

**What it is**: Encapsulates complex object creation logic.

**When to use**:
- Object creation is complex
- Multiple steps required
- Need to enforce invariants during creation
- Creation involves other objects

**Benefits**:
- Encapsulates creation complexity
- Maintains encapsulation of created objects
- Single place for creation logic
- Can enforce invariants

**Implementation**:
```python
class OrderFactory:
    def create_order(self, customer_id: CustomerId, items: List[OrderItemData]) -> Order:
        if not items:
            raise ValueError("Order must have items")
        
        order = Order(OrderId.generate(), customer_id)
        
        for item_data in items:
            order.add_item(
                item_data.product_id,
                item_data.quantity,
                item_data.price
            )
        
        return order
```

**When NOT to use**: Simple object creation (just use constructor)

---

## Specification

**What it is**: A predicate-like Value Object that states a constraint on the state of another object — it can test any candidate to see if it satisfies the criteria. Keeps a business rule as a first-class object in the domain layer instead of buried in procedural code.

**When to use**: A rule (e.g. "invoice is delinquent", "container is suitable") is prominent in the domain but has no good home on an entity — evaluating it needs data outside the host object's responsibility, the rule appears in multiple objects, or it dominates design conversations yet hides in `if` statements.

**Three uses (conceptually identical)**:
1. **Validation** — test one object against the criteria
2. **Selection / querying** — pick the subset of a collection that satisfies it
3. **Building to order** — specify the creation of a new object that will satisfy it

**Benefits**:
- Rule lives in the domain layer as a named, discussable concept
- Same rule reused across validation, querying, and construction (no contradictory copies)
- Immutable Value Object → safe to share, easy to test
- A Factory can configure it from other sources (account, policy DB) without coupling those to the host entity

**Implementation**:
```python
class Specification(ABC):
    @abstractmethod
    def is_satisfied_by(self, candidate) -> bool: ...

class DelinquentInvoiceSpecification(Specification):
    def __init__(self, current_date: date):
        self.current_date = current_date  # used and discarded on one date

    def is_satisfied_by(self, invoice: Invoice) -> bool:
        firm_deadline = invoice.due_date + timedelta(
            days=invoice.customer.payment_grace_period)
        return self.current_date > firm_deadline

# Selection via the repository, keeping the rule out of the repository:
delinquent = invoice_repo.select_satisfying(
    DelinquentInvoiceSpecification(today))
```

**Key rules**:
- Immutable Value Object; the predicate method reads like the Ubiquitous Language (`is_satisfied_by`)
- For querying large collections, let the Specification drive a Repository query rather than loading everything into memory — keep table/SQL details out of the domain
- See `03_refactoring.md` → Declarative Design for combining Specifications with `and` / `or` / `not`

**Common mistake**: Embedding the rule inside the Repository query method (the rule should stay in the Specification; the Repository only provides generic, specialized queries)

---

## Modules (a.k.a. Packages)

**What it is**: A named partition of the model that gives two views — detail *within* a module, and relationships *between* modules without interior detail. Modules are part of the model, not just a code-filing system. Cognitive overload (not just technical layering) is the primary motivation.

**When to use**: Always — but choose modules by *meaning*, and let them coevolve with the model instead of freezing the early-project package structure.

**Benefits**:
- Names enter the Ubiquitous Language ("let's talk about the *customer* module")
- Low coupling lets you reason about one module with minimal reference to others
- High cohesion concentrates richly related concepts together
- "If the model tells a story, the modules are its chapters"

**How to choose**:
1. Pick modules that tell the story of the system and hold a cohesive set of concepts
2. If that doesn't yield low coupling, change the *model* — look for an overlooked concept — rather than splitting on technical lines
3. When you must trade off, favor conceptual clarity over minimizing inter-module references
4. Refactor modules along with the model (it's harder and rarer than refactoring classes, but don't let names lag the model's understanding)

**Anti-patterns**:
- **Infrastructure-driven packaging** that fragments one domain object across tiers (e.g. J2EE entity-bean/session-bean split) — robs the model of cohesion
- Splitting purely by technical type ("controllers", "dtos") so related domain concepts scatter
- *Useful* technical separation: keeping the domain layer in its own packages, isolated from UI/infrastructure (see Layered Architecture)

---

## Layered Architecture

**What it is**: Separate concerns into layers with dependencies flowing downward.

**Layers**:
1. **User Interface**: Presentation, API endpoints
2. **Application**: Use case orchestration, transactions
3. **Domain**: Business logic, entities, services
4. **Infrastructure**: Persistence, external services

**Benefits**:
- Clear separation of concerns
- Domain logic isolated from technical details
- Easier to test domain independently
- Can swap infrastructure implementations

**Key rules**:
- Domain layer has no dependencies on other layers
- Application layer orchestrates, domain implements
- Infrastructure depends on domain (not reverse)

---

## Associations

**What it is**: Every traversable association in the model maps to a real software mechanism (object pointer, collection, DB lookup). General many-to-many *bidirectional* associations are expensive and communicate little, so constrain them.

**Three ways to make associations tractable**:
1. **Impose a traversal direction** (make it one-directional)
2. **Add a qualifier** to reduce multiplicity
3. **Eliminate** non-essential associations

**Why**: "It is important to constrain relationships as much as possible." Constraints that reflect the domain's natural bias make the design more communicative *and* simpler — and lend significance to the bidirectional associations that genuinely remain.

**Example**: "Country ↔ President" is bidirectional one-to-many over time, but we rarely ask which country a president led → impose unidirectional traversal Country → President. Add the qualifier "in year X" and it reduces to one-to-one, embedding a real rule (one president at a time).

**Red flag**: A bidirectional many-to-many with no traversal direction — you've captured no insight into which direction matters.

---

## The Smart UI "Anti-Pattern"

**What it is**: Put all business logic directly into the UI — small per-screen functions with embedded rules over a shared relational database, built with 4GL/visual tools. Explicitly *forgoes* a separate domain layer.

**When it's actually the right call**: Simple, data-entry-dominated projects with few business rules, short timelines, modest expectations, and a team not made of advanced object modelers. For them, forcing Model-Driven Design + Layered Architecture imposes a learning curve and infrastructure cost that can sink the project.

**Why it conflicts with DDD**: It is "an alternate, mutually exclusive fork in the road, incompatible with the approach of domain-driven design." None of the other patterns apply without domain/UI separation.

**Key rule**: Choose it *consciously* and commit — use 4GL-style tools, not a flexible language. "Just using a flexible language doesn't create a flexible system, but it may well produce an expensive one." You exit it only by replacing whole applications.

**Disadvantages**: No reuse/abstraction (rules duplicated per screen), integration only via the database, a hard refactoring ceiling — "Complexity buries you quickly... There is no graceful path to richer behavior."

---

## Other Kinds of Isolation

Infrastructure and UI aren't the only things that blur a domain model. Two more:
- **Other teams' models of the same domain**, and **other unintegrated domain components** → addressed by **Bounded Context** and **Anticorruption Layer** (`04_strategic_design.md`).
- **A single model grown too large and unwieldy** → tamed by **Distillation** (`04_strategic_design.md`), separating essential from peripheral.

---

## Mixing Non-Object Paradigms

**What it is**: A domain model need not be an object model (rules engines, workflow engines, logic programming all qualify). When major parts of a domain fit a different paradigm, it's tempting to model each part in the paradigm that fits and mix tool sets.

**Four rules of thumb**:
1. **Don't fight the implementation paradigm** — find model concepts that fit it
2. **Lean on the Ubiquitous Language** to keep heterogeneous parts from diverging
3. **Don't get hung up on UML** — use whatever notation expresses the concept
4. **Be skeptical** — "multiple paradigms complicate matters enormously"; exhaust the dominant paradigm first

**Red flag**: An app "fractured in two" — a static object store plus an ad hoc rules layer that has lost almost all connection to the object model.

---

## Designing Objects for Relational Databases

The relational database is the most common non-object component, and uniquely intimate because it stores the objects' own persistent data. When the DB is the object store:

**Key rule**: "Don't let the data model and the object model diverge far, regardless of the powers of the mapping tools. Sacrifice some richness of object relationships to keep close to the relational model. Compromise some formal relational standards, such as normalization, if it helps simplify the object mapping."

- A table row holds an object (perhaps with Aggregate subsidiaries); a foreign key translates to a reference to another Entity
- Keep mappings transparent; use the Ubiquitous Language so table/column names correspond to object names
- **Red flag**: processes *outside* the object system reading/writing the store directly — they can violate object-enforced invariants and freeze the schema, blocking refactoring

