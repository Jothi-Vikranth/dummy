# Part I: Domain Modeling Fundamentals

## Ubiquitous Language

**What it is**: Shared vocabulary between developers and domain experts used consistently in code, conversations, and documentation.

**When to use**: Always. Every project needs this from day one.

**Benefits**:
- Eliminates translation between business and technical language
- Reduces misunderstandings and bugs
- Code becomes self-documenting
- Easier onboarding for new team members

**How to implement**:
1. Identify key domain terms in conversations with experts
2. Use exact terms in class names, method names, variables
3. Avoid technical jargon that domain experts don't use
4. Evolve language as understanding deepens
5. Document in glossary and reference in code reviews

**Red flags**:
- "UserManager" instead of "CustomerService" (if domain calls them customers)
- "process()" instead of "approveOrder()"
- Different terms for same concept in different parts of code

---

## Model-Driven Design

**What it is**: Domain model is the foundation of the design, not just a data structure. Business logic lives in the model.

**When to use**: Complex business domains where logic changes frequently.

**Benefits**:
- Business rules centralized in domain objects
- Changes to business logic isolated to domain layer
- Easier to test business rules in isolation
- Model reflects actual business processes

**How to implement**:
1. Model captures business rules, not just data
2. Entities have behavior, not just getters/setters
3. Domain logic in domain objects, not services
4. Database schema follows domain model
5. Keep infrastructure concerns separate

**Anti-pattern**: Anemic domain model (entities with only getters/setters, all logic in services)

---

## Knowledge Crunching

**What it is**: Continuous collaboration between developers and domain experts to deepen understanding.

**When to use**: Throughout project lifecycle, especially when:
- Starting new features
- Encountering confusing requirements
- Finding inconsistencies in the model

**Benefits**:
- Discovers hidden complexity early
- Prevents costly rework from misunderstanding
- Creates shared mental model
- Identifies core vs. supporting subdomains

**How to implement**:
1. Regular workshops with domain experts
2. Sketch models on whiteboards collaboratively
3. Challenge assumptions and edge cases
4. Document insights immediately
5. Refactor code to match new understanding

---

## Hands-On Modelers

**What it is**: Developers who write code also design the domain model. No separation between modelers and coders.

**When to use**: Always in DDD projects.

**Benefits**:
- Faster feedback loop between model and implementation
- Developers understand why model works this way
- No translation loss between designer and implementer
- Model evolves based on implementation insights

**How to implement**:
1. Same people write code and design model
2. Model discussions include code examples
3. Refactor code based on modeling insights
4. No handoffs between architects and developers

---

## Ingredients of Effective Modeling

**What it is**: The five interlocking practices that turn raw team knowledge into a useful, evolving model. Use as a checklist when starting or auditing a modeling effort — if one is missing, the model drifts or stalls.

1. **Bind the model and the implementation** — forge the link early, maintain it through every iteration
2. **Cultivate a language based on the model** (Ubiquitous Language)
3. **Develop a knowledge-rich model** — objects have behavior and enforce rules, not just data
4. **Distill the model** — add central concepts, drop ones that don't prove useful
5. **Brainstorm and experiment** — turn discussions into "laboratories of the model"

> "It is the creativity of brainstorming and massive experimentation, leveraged through a model-based language and disciplined by the feedback loop through implementation, that makes it possible to find a knowledge-rich model and distill it."

---

## Continuous Learning

**What it is**: Deliberate, ongoing growth of domain knowledge. We never know enough at the start, and projects constantly leak knowledge (people leave, teams reorganize, code and docs fail to capture insight).

**Why it matters**: Domains that look technically simple are deceiving — ignorance breeds false assumptions. "Highly productive teams grow their knowledge consciously, practicing continuous learning." Build a stable core of self-educated members who become better knowledge crunchers; learning the *specific* domain matters as much as general modeling skill.

**Mindset**: "A voyage of discovery has to start somewhere." Early work that gets discarded still mattered — it set knowledge crunching in motion.

---

## Knowledge-Rich Design

**What it is**: A model that captures business *rules*, activities, and policies explicitly — not just entities and values. Go beyond "find the nouns."

**Why it matters**: Domain experts navigate complex, sometimes contradictory rules with unconscious common sense; software can't. Make important rules explicit and accessible so experts can verify them and the feedback loop closes.

**Red flag → fix**: An "allow 10% overbooking" rule hidden as a guard clause `if (cargo.size() > voyage.capacity() * 1.1)` inside `makeBooking`. Extract it into an explicit `OverbookingPolicy.is_allowed(cargo, voyage)` so overbooking reads as the distinct business policy it is. (See `03_refactoring.md` → Making Implicit Concepts Explicit.)

---

## Deep Models

**What it is**: Useful models rarely lie on the surface. Through continuous learning the team discards superficial elements and finds subtle abstractions that "pierce to the heart of the matter."

**Why it matters**: A model can satisfy the requirements yet still leave experts dissatisfied because it misses how they actually think about their business. Pursue depth when experts feel something essential is being missed. "Knowledge crunching is an exploration, and you can't know where you will end up."

**Example**: The shipping model shifted, after months of crunching, from "moving containers from place to place" to "transferring responsibility for cargo from entity to entity" — the whole model's center of gravity changed.

---

## Modeling Out Loud

**What it is**: Using spoken language as a modeling tool — exploring scenarios aloud with model elements quickly exposes a model's rough edges. People naturally resolve differences in meaning when they talk; diagrams don't give this.

> "Play with the model as you talk about the system. Describe scenarios out loud using the elements and interactions of the model... then take those new ideas back down to the diagrams and code."

**Example**: Progression from "it can look up the stops... and stick them in the database" (vague, technical) to "A Routing Service finds an Itinerary that satisfies a Route Specification" — the ear detects which phrasing is clean.

---

## One Team, One Language

**What it is**: A single shared language across developers and domain experts. The linguistic divide should never run between business and technical people.

**Key rule**: "If sophisticated domain experts don't understand the model, there is something wrong with the model." Technical jargon and deep domain jargon are fine as *extensions*, but dialects "should not contain alternative vocabularies for the same domain that reflect distinct models."

**Red flag**: Collecting requirements in a separate "user terminology" distinct from the model. Instead, reframe requirements in the refined Ubiquitous Language — experts can then write use cases and acceptance tests in it.

---

## Documents and Diagrams (and Explanatory Models)

**What it is**: Diagrams and documents complement code and speech — they don't replace them. UML conveys relationships but cannot state the *meaning* of concepts or what objects are *meant to do*.

**Guidance**:
- "Always remember that the model is not the diagram." Keep diagrams minimal (sketch 3–5 objects to anchor a discussion); let code carry the detail.
- Prefer "a text document illustrated with selective and simplified diagrams" over a diagram drowning in annotations.
- Two tests for any document: it should *complement* code and speech (not redo what code already does), and it should *stay current* — judged by whether its terms appear in the Ubiquitous Language and code.
- **Explanatory models**: a separate, deliberately non-software view used purely to teach the domain. "There is no need for explanatory models to be object models, and it is generally best if they are not" — avoid UML so no one assumes a 1:1 correspondence with the design.

**Red flag**: A wall-sized "complete" class diagram — too detailed yet missing behavior and constraints. "No one can see the forest for the trees."

---

## Letting the Bones Show: Why Models Matter to Users

**What it is**: Basing the UI on the real domain model so the design's "bones" show through to users. A UI that fakes a different model only works if the illusion is perfect — otherwise it leaks, confusing users and causing bugs.

> "When a design is based on a model that reflects the basic concerns of the users and domain experts, the bones of the design can be revealed to the user... yielding consistent, predictable behavior."

**Red flag**: IE "Favorites" presented as named lists but stored as files whose names are URLs — typing an illegal filename character triggers a baffling error, or data is silently stripped. "Quietly changing data is completely unacceptable in most applications."

---

## Modeling Paradigms and Tool Support

**What it is**: Model-Driven Design pays off only in a paradigm and tooling that let you build direct, literal analogs of model concepts — which is why OO dominates (objects, associations, classes, messaging are real constructs that mirror the model).

**Key point**: "MODEL-DRIVEN DESIGN has limited applicability using languages such as C, because there is no modeling paradigm that corresponds to a purely procedural language." Procedural code links functions "based on anticipated paths of execution, rather than by conceptual connections in the domain model." (See `02_tactical_patterns.md` → Mixing Non-Object Paradigms for heterogeneous systems.)

