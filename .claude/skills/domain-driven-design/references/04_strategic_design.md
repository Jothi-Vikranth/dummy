# Part IV: Strategic Design

## Bounded Context

**What it is**: Explicit boundary within which a domain model applies. Different contexts can have different models of same concepts.

**When to use**:
- Different teams with different responsibilities
- Different parts of system need different models
- Integration with external systems
- Managing complexity in large systems

**Benefits**:
- Models can diverge where appropriate
- Reduces coupling between teams
- Allows teams to move independently
- Clear ownership boundaries

**Example**:
```
Sales Context:
- Customer (contact info, purchase history)

Shipping Context:  
- Customer (delivery address, preferences)

Different models, same concept
```

**Key rules**:
- One ubiquitous language per context
- Explicit integration points between contexts
- Each context can have its own database
- Teams own their contexts

---

## Continuous Integration

**What it is**: A process that keeps a single Bounded Context internally sound as many people change it. Within a context, the model tends to fragment — people misunderstand each other's objects, or duplicate concepts they're afraid to touch.

**When to use**: Any Bounded Context worked on by more than a two-person task.

**Operates at two levels**:
- **Concepts** — relentless, constant exercise of the Ubiquitous Language so the team shares one evolving model
- **Implementation** — a systematic merge/build/test process that exposes model splinters early

**Key practices**:
- Step-by-step, reproducible merge/build
- Automated test suites
- A small upper limit on the lifetime of unintegrated changes (most Agile teams merge at least daily)

**Scope rule**: Essential *only within* a Bounded Context. Don't apply the same pace to relationships between neighboring contexts — translation across contexts is handled differently.

---

## Context Map

**What it is**: Visual representation of bounded contexts and relationships between them.

**When to use**: Multiple teams/contexts that need to integrate.

**Benefits**:
- Makes integration points explicit
- Clarifies team relationships
- Identifies translation needs
- Shows system-wide structure

**Relationship patterns documented in map**:
- Shared Kernel
- Customer-Supplier
- Conformist
- Anticorruption Layer
- etc.

---

## Shared Kernel

**What it is**: Subset of domain model shared between two contexts. Both teams must coordinate changes.

**When to use**:
- Very closely related contexts
- High trust between teams
- Benefit of shared model outweighs coordination cost

**Benefits**:
- Reduces duplication
- Ensures consistency
- Tighter integration

**Drawbacks**:
- Requires coordination
- Slows both teams
- Increases coupling

**Rules**:
- Keep shared portion small
- Both teams must agree on changes
- Can't change without coordinating

---

## Customer-Supplier

**What it is**: Downstream team (customer) depends on upstream team (supplier). Upstream considers downstream needs.

**When to use**:
- Clear dependency direction
- Upstream willing to accommodate downstream
- Regular communication between teams

**Benefits**:
- Clear responsibility
- Downstream can influence upstream
- Negotiated interface

**Implementation**:
- Downstream specifies needs
- Upstream provides APIs
- Regular syncs on changes

---

## Conformist

**What it is**: Downstream conforms to upstream model completely. No translation.

**When to use**:
- Upstream won't change for you
- Cost of translation too high
- Upstream model is "good enough"

**Benefits**:
- Simple integration
- No translation layer needed
- Less code to maintain

**Drawbacks**:
- Stuck with upstream's model
- No protection from upstream changes
- May not fit your needs perfectly

---

## Anticorruption Layer

**What it is**: Translation layer protecting your domain model from external systems.

**When to use**:
- Integrating with legacy systems
- External model doesn't fit your domain
- Want to isolate from external changes
- External system poorly designed

**Benefits**:
- Domain model stays pure
- External changes isolated
- Can use your own language internally
- Protects from bad upstream models

**Implementation**:
```python
# External system uses primitive types
class ExternalOrderAPI:
    def get_order(self, id: str) -> dict:
        pass

# Anticorruption Layer translates
class OrderAdapter:
    def __init__(self, external_api: ExternalOrderAPI):
        self.api = external_api
    
    def find_order(self, order_id: OrderId) -> Order:
        external_data = self.api.get_order(str(order_id))
        return self._translate_to_domain(external_data)
    
    def _translate_to_domain(self, data: dict) -> Order:
        # Convert external format to your domain model
        return Order(
            order_id=OrderId(data['id']),
            customer_id=CustomerId(data['customer']),
            # ...
        )
```

**Key rules**:
- All external access goes through layer
- Translates between models
- Both directions (inbound/outbound)

---

## Separate Ways

**What it is**: Declaring that two Bounded Contexts have *no* connection at all, so each can find simple, specialized solutions within a small scope.

**When to use**:
- Two sets of functionality have no indispensable relationship
- Integration's benefit is small relative to its cost
- Teams don't call each other's functionality or share data during operations

**Benefits**:
- Each context stays simple and specialized (no forced abstraction to cover all cases)
- No coordination overhead

**Trade-off**: Forecloses options — merging models developed in isolation later is hard and may need complex translation layers. Features can still be composed in the UI or middleware; just no shared logic.

---

## Open Host Service

**What it is**: A published protocol exposing a subsystem as a set of Services, so any number of other systems can integrate with it — instead of building a custom translation layer for each one.

**When to use**: A subsystem is in high demand for integration by *many* others, and its resources can be described as a cohesive set of Services. (For one-off integration, prefer a per-system Anticorruption Layer.)

**Benefits**:
- One protocol to maintain instead of N bespoke translators
- Moves the team from maintenance mode back to development

**Therefore**: Define and open a Service protocol for all who need to integrate. Enhance it for new requirements — but when a single consumer has idiosyncratic needs, use a one-off translator for that case so the shared protocol stays simple and coherent. Consider expressing the interchange model as a Published Language to reduce coupling.

---

## Published Language

**What it is**: A well-documented shared language (often industry-standard) used as the common medium of communication between Bounded Contexts; each side translates into and out of it.

**When to use**:
- Two models must exchange information and direct translation between them is complex/undocumented
- Businesses exchange data and neither should adopt the other's domain model
- An existing model would otherwise become frozen by serving as the interchange format

**Benefits**:
- Decouples participants from each other's internal models
- Stable, documented contract that doesn't freeze either party's evolving model
- Can reuse an existing standard (e.g. an XML/DTD industry schema, or a documented API subset) rather than inventing one

**Therefore**: Use a documented shared language that expresses the necessary domain information, translating as needed at the boundary. Often pairs with an Open Host Service (the protocol) — the Published Language is the model the protocol speaks.

---

## Core Domain

**What it is**: The subdomain that provides competitive advantage. Where you want to invest most.

**When to use**: Identifying where to focus effort and best developers.

**Benefits**:
- Focuses resources on what matters most
- Justifies investment in quality
- Clarifies strategic value

**How to identify**:
- Provides business differentiation
- Where expertise gives advantage
- Frequently changing due to business needs
- Complex domain logic

**Investment strategy**:
- Best developers on core domain
- High test coverage
- Regular refactoring
- Close collaboration with domain experts

---

## Generic Subdomain

**What it is**: Supporting functionality needed but not specific to your business.

**Examples**:
- User authentication
- Email sending
- Payment processing
- Reporting

**When to identify**: Understanding where NOT to invest heavily.

**Strategy**:
- Use off-the-shelf solutions
- Minimal custom code
- Standard implementations
- Lower testing standards acceptable

---

## Distillation

**What it is**: Process of separating core domain from supporting elements.

**When to use**: System has grown complex, need to clarify what's essential.

**Benefits**:
- Focuses attention on core
- Makes architecture clearer
- Easier to communicate system structure
- Guides investment decisions

**Techniques**:
- Identify core domain
- Extract generic subdomains
- Create abstract core (interfaces for essentials)
- Segregated core (physical separation)

---

## Domain Vision Statement

**What it is**: Short description of core domain value proposition.

**When to use**: Beginning of project, or when refocusing.

**Benefits**:
- Aligns team understanding
- Guides architectural decisions
- Clarifies priorities
- Communicates to stakeholders

**Format**: 1-2 paragraphs describing:
- What problem is solved
- Core domain capabilities
- What makes it unique

---

## Distillation Techniques (escalating)

The Vision Statement is the lightest distillation tool. When you need more, escalate:

### Highlighted Core

**What it is**: A lightweight supplement that points at the specific Core model elements — a short "distillation document" or a few flagged classes/diagrams — so the team doesn't have to re-filter the model in their heads each day.

**When to use**: You can't yet physically separate the Core (constraints, or undifferentiated legacy code), but the team still needs to *see* and share what the Core is to refactor toward it.

**Benefit**: Provides mental anchor points and entry points; cheap, and works for both heavy-UML and code-as-model (XP) teams.

### Cohesive Mechanism

**What it is**: A conceptually coherent computational "how" extracted into a separate lightweight framework with an Intention-Revealing Interface, so the rest of the domain can express the "what".

**When to use**: A complex algorithm (especially a recognizable formalism — graph traversal, a numeric method) is bloating the model and swamping the concepts that express the problem.

**Therefore**: Partition the mechanism into its own framework; expose it through an intention-revealing interface; let the domain delegate the intricate solution to it. (Distinct from a Generic Subdomain: a mechanism solves *how*; a generic subdomain models a supporting *what*.)

### Segregated Core

**What it is**: Refactoring the model so Core concepts are separated from supporting players into their own cohesive packages — strengthening Core cohesion and cutting its coupling to everything else.

**When to use**: Core elements are tangled with generic/supporting ones, so the most important relationships aren't visible and the design is weakening.

**Therefore**: Factor generic and supporting elements into other objects/packages, even if it means splitting highly coupled elements. The leftover residue can stay roughly where it is for now; what matters is that the Core is clear.

### Abstract Core

**What it is**: The most fundamental domain concepts, factored into abstract classes/interfaces in a dedicated Core module, so cross-module interaction happens through these polymorphic abstractions.

**When to use**: Even the Core is large, and subdomains in separate modules interact so much that you get either tangled references or obscure indirection.

**Therefore**: Identify the most fundamental concepts; express them as abstract types in a Core module that carries most of the cross-module interaction. Only valuable when the polymorphic interfaces correspond to *real* domain concepts — not a technical trick.

---

## Large-Scale Structure

Patterns for organizing the whole system above the level of Bounded Contexts and Modules — System Metaphor, Responsibility Layers, Knowledge Level, Pluggable Component Framework — plus how to combine the three strategic principles and the Six Essentials for strategic decision-making.

**See `05_large_scale_structure.md`** for the full treatment (book Chapters 16–17).

**Warning**: Don't over-engineer early. Structure must *evolve* with the application (Evolving Order); an ill-fitting structure is worse than none.

