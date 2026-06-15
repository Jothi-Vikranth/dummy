# Part III: Refactoring & Supple Design

## Breakthrough

**What it is**: Sudden deeper insight into the domain that leads to significant model improvement.

**When it happens**:
- After struggling with complexity
- When model doesn't match expert language
- When implementation feels unnatural

**How to recognize**:
- "Aha!" moment in domain conversations
- Realizes current model misses key concept
- Finds simpler way to express complex rules

**After breakthrough**:
1. Refactor immediately while insight is fresh
2. Rename classes to match new understanding
3. Update documentation
4. Share insight with team

---

## Intention-Revealing Interfaces

**What it is**: Method and class names that clearly express purpose without needing to read implementation.

**When to use**: Always. Every public method.

**Benefits**:
- Self-documenting code
- Easier to understand and maintain
- Reduces need for comments
- Matches ubiquitous language

**Examples**:

❌ **Bad**:
```python
def process(self, x, y):
    pass

def calc(self):
    pass
```

✅ **Good**:
```python
def transfer_funds(self, from_account: Account, to_account: Account, amount: Money):
    pass

def calculate_shipping_cost(self) -> Money:
    pass
```

---

## Side-Effect-Free Functions

**What it is**: Query methods that return results without modifying state.

**When to use**: Whenever possible for query operations.

**Benefits**:
- Easier to reason about
- Can call multiple times safely
- Better for testing
- Enables caching

**Implementation**:
```python
class Account:
    def balance(self) -> Money:
        # Returns value, doesn't modify state
        return self._balance
    
    def can_withdraw(self, amount: Money) -> bool:
        # Query only, no side effects
        return self._balance >= amount
    
    def withdraw(self, amount: Money) -> None:
        # Command, has side effects
        if not self.can_withdraw(amount):
            raise InsufficientFundsError()
        self._balance -= amount
```

**Pattern**: Separate queries from commands (CQRS principle)

---

## Assertions

**What it is**: Make invariants explicit in code through validation.

**When to use**: 
- Object construction
- State changes
- Pre/post conditions

**Benefits**:
- Documents constraints
- Fails fast when violated
- Prevents invalid state

**Implementation**:
```python
class DateRange:
    def __init__(self, start: date, end: date):
        if start > end:
            raise ValueError("Start date must be before end date")
        self.start = start
        self.end = end
    
    def contains(self, date: date) -> bool:
        return self.start <= date <= self.end
```

---

## Conceptual Contours

**What it is**: Break responsibilities at natural conceptual boundaries.

**When to use**: Deciding how to split classes/methods.

**Benefits**:
- Natural, understandable divisions
- High cohesion within boundaries
- Low coupling across boundaries
- Changes isolated to one contour

**Example**:

❌ **Bad** (arbitrary split):
```python
class OrderProcessor:
    def validate_and_calculate(self, order): pass
```

✅ **Good** (natural contours):
```python
class OrderValidator:
    def validate(self, order): pass

class PricingCalculator:
    def calculate_total(self, order): pass
```

---

## Standalone Classes

**What it is**: Classes with minimal dependencies that can be understood in isolation.

**When to use**: When value object or utility logic is independent.

**Benefits**:
- Easier to test
- Reusable across contexts
- Simpler mental model
- Less coupling

**Example**:
```python
@dataclass(frozen=True)
class Money:
    # No dependencies, fully self-contained
    amount: Decimal
    currency: str
    
    def add(self, other: 'Money') -> 'Money':
        if self.currency != other.currency:
            raise ValueError("Currency mismatch")
        return Money(self.amount + other.amount, self.currency)
```

---

## Closure of Operations

**What it is**: Operations that return the same type they accept.

**When to use**: Mathematical or additive operations.

**Benefits**:
- Can chain operations
- Natural, fluent interface
- Easier to compose

**Example**:
```python
class Money:
    def add(self, other: Money) -> Money:  # Money → Money
        return Money(self.amount + other.amount, self.currency)
    
    def multiply(self, factor: Decimal) -> Money:  # Money → Money
        return Money(self.amount * factor, self.currency)

# Enables chaining
total = price.multiply(quantity).add(tax)
```

---

## Making Implicit Concepts Explicit

**What it is**: Listening for concepts that are implied in conversation but missing from the model, then giving them a name and a place. The test for whether a hidden concept deserves modeling: *do the domain experts talk about it?* If yes, make it explicit; if it's only a mechanism of the program, hide it.

**How to dig out concepts**:
- Listen to the language — a word experts use that has no model counterpart is a candidate
- Scrutinize awkward parts of the design; clumsiness often marks a missing concept
- Contemplate contradictions between experts — reconciling them can reveal a deeper model
- Read the field's literature; brainstorm and expect trial and error

**Two important categories of less-obvious concepts:**

### Constraints as objects

When an invariant distorts its host object, factor it out. **Warning signs** a constraint needs its own home:
1. Evaluating it needs data that doesn't otherwise fit the object
2. Related rules appear across multiple unrelated objects (forcing duplication/inheritance)
3. Much design conversation centers on the constraint, yet it's hidden in procedural code

First step is always to give the constraint an intention-revealing method name (e.g. `constrained_to_capacity`). When that isn't enough, promote it to an explicit object — often a **Specification** (see `02_tactical_patterns.md`).

### Processes as domain objects

Don't make procedures prominent — objects should encapsulate them. But a process that *exists in the domain* and that experts discuss deserves explicit expression:
- A **Service** expresses the process while encapsulating a complex algorithm
- When there's more than one legitimate way to run it, make the algorithm an object — the choice between processes becomes a choice between **Strategy** objects

---

## Declarative Design

**What it is**: A style where client code reads like a statement of intent rather than a sequence of steps. Once a design has Intention-Revealing Interfaces, Side-Effect-Free Functions, and Assertions, you have combinable elements whose meaning and effects are obvious — you're edging into declarative territory.

**The canonical example — combining Specifications**: a Specification is a predicate, and predicates combine with `and` / `or` / `not`. These operations are closed under predicates, so combinations exhibit Closure of Operations.

```python
class Specification(ABC):
    @abstractmethod
    def is_satisfied_by(self, candidate) -> bool: ...
    def and_(self, other): return AndSpecification(self, other)
    def or_(self, other):  return OrSpecification(self, other)
    def not_(self):        return NotSpecification(self)

class AndSpecification(Specification):
    def __init__(self, a, b): self.a, self.b = a, b
    def is_satisfied_by(self, c): return self.a.is_satisfied_by(c) and self.b.is_satisfied_by(c)
# OrSpecification / NotSpecification follow the same shape

# Build complex rules declaratively from simple parts:
both  = ventilated.and_(armored)
cheap = ventilated.not_().and_(armored.not_())
```

**Benefits**: complex rules built from simple, named parts; combinations read as a declaration in the language of the domain; the rule stays in the domain layer and is independently testable.

---

## Relating Design Patterns to the Model

GoF patterns can serve as *domain* patterns, not just implementation tricks — but only when the pattern idea genuinely fits the domain concept, adding a layer of *meaning* on top of the technical solution.

### Strategy (a.k.a. Policy)

**Use when**: A domain process has more than one legitimate way of being carried out, and the conditional logic for choosing is smeared throughout the computation.

**Therefore**: Factor the varying part of the process into a separate strategy object; factor apart a rule and the behavior it governs. Multiple strategy objects represent the different ways the process can be done — and when the strategy maps to a real business policy, the pattern becomes more than an implementation convenience.

```python
class LegMagnitudePolicy(ABC):  # the Strategy
    @abstractmethod
    def magnitude(self, leg: Leg) -> float: ...

class FastestPolicy(LegMagnitudePolicy): ...
class CheapestPolicy(LegMagnitudePolicy): ...

# Routing service is now unconditional; the policy is passed in.
itinerary = routing_service.find(spec, policy=CheapestPolicy())
```

### Composite

**Use when**: An important object is made of parts that are themselves the *same conceptual type* as the whole, nesting to arbitrary depth (e.g. a Route made of Routes made of Legs).

**Therefore**: Define an abstract type covering all members. Containers implement information-returning methods by aggregating their contents; leaves implement them from their own values. Clients deal only with the abstract type and never distinguish leaf from container. The power is the rigorous symmetry — the same questions answered identically at every level.

**First check**: Is there a *true* whole-part hierarchy and a real shared abstraction? Don't apply Composite just because recursion is convenient.

---

## Applying Analysis Patterns

**What they are**: Higher-level, domain-specialized groups of concepts — "groups of concepts that represent a common construction in business modeling" (Fowler). They give you a model that is already expressive, implementable, and aware of subtleties costly to learn by trial and error. They are *knowledge to draw on*, not off-the-shelf solutions.

**When to use**: You recognize a familiar web of responsibilities in a new problem and want a richer starting point that carries others' implementation experience and reasoning.

**Key rule**: Use them as starting points for iterative Model-Driven Design, then refactor to fit. Critically — "When you use a term from a well-known analysis pattern, take care to keep the basic concept it designates intact, however much the superficial form might change." If your concept genuinely diverges, **rename** rather than corrupt the established term (protects the Ubiquitous Language).

**Caution**: A pattern "hardly ever is the answer to your particular needs." Don't apply blindly; the result often resembles the documented form but adapted, sometimes ending up barely related.

**Example (Earning Interest with Accounts)**: Developers mine the Account/Entry/Transaction pattern but discover Transaction doesn't fit — it implies moving money between accounts all at once, while their interest *accruals* and *payments* are decoupled and days apart. They drop Transaction, keep Account/Entry, and adopt the expert's word "accrual" — making an implicit concept explicit.

**Cue**: When code "swept under the rug" (a batch script, a calculator) keeps getting more complicated and looks like mere application logic, suspect a hidden domain model — analysis patterns are good at revealing such blind spots.

---

## Refactoring Toward Deeper Insight (the process)

**What it is**: The *macro* process — above keyboard-level micro-refactoring — for pursuing better domain models. Rests on three things: live in the domain, keep looking at things a different way, and maintain an unbroken dialog with domain experts. Trigger it whenever the design no longer expresses the team's current understanding — not only when code is messy.

- **Initiation** — A refactor may start from code awkwardness *or* from clean code that no longer fits (its language has drifted from the experts', new requirements don't fit naturally, or a developer simply learned enough to see a clearer model). *Seeing* the trouble spot is the hardest part.
- **Exploration Teams** — Pull ~4–5 people (strong modelers / domain-area knowledge, plus an expert if subtle). Brainstorm 30–90 min sketching UML and walking scenarios. Keys: **self-determination** (form on the fly, disband when done), **scope and sleep** (a few short meetings beat one marathon; if stuck, you took on too much — pick a smaller aspect), **exercise the Ubiquitous Language**.
- **Prior Art** — Don't reinvent. Draw on books, domain literature, analysis patterns, design patterns (when they fit both an implementation need *and* a model concept), and established formalisms. All *feed* knowledge-crunching; none is a cookbook.
- **A Design for Developers** — Software is also for the developers who change it. Aim for a *supple design* that communicates intent, makes consequences of change predictable, and is fine-grained only where change is most common.
- **Timing** — "If you wait until you can make a complete justification for a change, you've waited too long." Teams overweight the visible cost of changing code and underweight the hidden cost of an awkward design. But: don't refactor the day before a release, don't indulge virtuosity that misses the domain core, and don't introduce a "deeper model" no expert would actually use.
- **Crisis as Opportunity** — Insight arrives as "punctuated equilibrium": long refinement punctuated by sudden breakthroughs. A breakthrough often first *feels like a crisis* — the old model suddenly looks wrong. That discomfort signals you've reached a higher understanding; plunge through to the deep model rather than patching around it.

---

## Angles of Attack

**What it is**: You can't make a whole large system supple at once — choose strategic targets. Two broad approaches:

- **Carve off subdomains** — "You just can't tackle the whole design at once. Pick away at it." Factor out a part that suggests an approach (behaves like specialized math, or rules that can become a small declarative framework). Each extraction cleans up both the new module *and* the remainder. "It is more useful to make a big impact on one area... than to spread your efforts thin."
- **Draw on established formalisms, when you can** — Don't build a conceptual framework from scratch when a refined one exists. Adapt accounting, predicate logic, graph theory, arithmetic. "Many domains include math somewhere. Look for it. Dig it out." Specialized math is clean, combinable, and easy to understand.

