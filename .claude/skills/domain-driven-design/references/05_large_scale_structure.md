# Part IV: Large-Scale Structure & Bringing the Strategy Together

Organizing principles that span the *whole* system (Chapter 16), and how to combine the strategic tools and decide strategy (Chapter 17). These complement — not replace — Bounded Context and Distillation.

---

## Large-Scale Structure (and Evolving Order)

**What it is**: A language of high-level concepts, rules, roles, and relationships that spans the whole system, letting people understand each part's place in the whole without knowing its details. It mostly *shapes and explains* the model without appearing in it (you can't draw it in UML).

**When to use**: Large systems where well-named Modules + distillation are no longer enough to coordinate independent teams and keep the model coherent. **Optional** (unlike a Context Map).

**Key rule**: "Devise a pattern of rules or roles and relationships that will span the entire system and that allows some understanding of each part's place in the whole." Impose one only when a *fitting* structure is found — an ill-fitting structure is worse than none. Aim for the minimal set: **"Less is more."** A few flagged exceptions are fine; if they multiply, change or discard the structure.

**Evolving Order** (the governing principle): Do **not** impose structure up front. Up-front architecture freezes decisions, becomes a straitjacket as understanding deepens, and gets subverted. "Let this conceptual large-scale structure evolve with the application, possibly changing to a completely different type of structure along the way." A good fit is found only by iterating on a real project.

---

## System Metaphor

**What it is**: A loose, easily understood structure built around a concrete analogy that captures the team's imagination and steers design in a consistent direction. (A core XP practice.)

**When to use**: When a persuasive analogy emerges that conveys the central theme and gives developers and users a shared, tangible reference.

**Key rule**: Adopt the metaphor, organize the design around it, absorb it into the Ubiquitous Language — but "because all metaphors are inexact, continually reexamine the metaphor for over-extension or inaptness, and be ready to drop it if it gets in the way."

**Example**: The "firewall" — protects a local network from larger outside networks. Grasped instantly by novices, yet its baggage led to barriers too coarse that ignore internal threats.

**Caution**: Useful metaphors are rare; most projects never find one — that's fine. The role can be filled by the Ubiquitous Language. (Evans rejects the XP "naive metaphor" of using the domain model itself as the metaphor.)

---

## Responsibility Layers

**What it is**: Responsibility-driven design at large scale. When a domain has natural stratification, define conceptual layers around broad responsibilities and factor every object, Aggregate, and Module into exactly one layer.

**When to use**: When deep domain understanding reveals strata — concepts that change at different rates and for different reasons, against a backdrop of more stable concepts.

**Mechanics**: A **Relaxed Layered System** — a layer may use *any* lower layer, not only the one directly beneath. Upper layers depend on lower; lower layers stay independent of upper ones (upward communication via events, never two-way dependencies).

**Key rule**: "If you identify natural strata in the domain, cast them as broad abstract responsibilities. These responsibilities should tell a story of the high-level purpose and design of your system." Choose layers by **storytelling** (they express business priorities — a modeling decision, not technical), **conceptual dependency** (upper meaningful only against lower; lower meaningful alone), and **conceptual contours** (layers absorb the shearing between things that change at different rates).

**Recurring example layers** (capital-asset businesses — manufacturing, shipping):
- **Potential / Capability** — what *can* be done: resources, people, equipment, vendor contracts
- **Operation** — what *is being* done: current activities and plans (Cargo, Itinerary), composed of Potential objects
- **Decision Support** — what action/policy to choose: analysis and (semi-)automated decisions built on lower layers (e.g. the Router)
- **Policy** — the rules and goals: passive constraints that direct other layers (often via Strategy or a rules engine); pairs with Decision Support
- **Commitment** — what we have *promised*: like Policy (sets goals) but emerges/changes with activity like Operations; prominent in finance and insurance

Keep to **four, maybe five** layers — "must be ferociously distilled." When a feature doesn't fit (e.g. a routing rule that would make an Operations object depend on a Decision Support service), choose a different design that obeys the layers; if it forces many awkward choices, modify or discard the structure (Evolving Order).

---

## Knowledge Level

**What it is**: "A group of objects that describes how another group of objects should behave" (Fowler). Separates the self-describing part of the model — rules and types that constrain operational objects — into a distinct level, making constraints explicit and user-configurable. It is **Reflection applied to the domain layer** (built from ordinary domain objects, not language reflection).

**When to use**: When roles and relationships among Entities must vary or be reconfigured at install/run time. A static model is over-constrained; a fully flexible one is unusable and can't enforce the organization's own rules — Knowledge Level threads between.

**Key rule**: "Create a distinct set of objects that can be used to describe and constrain the structure and behavior of the basic model. Keep these concerns separate as two 'levels,' one very concrete, the other reflecting rules and knowledge that a user or superuser is able to customize."

**Not a layer**: dependencies run in *both* directions between the two levels. Unlike general reflection, it stays specific to the domain (more useful — like a Specification vs. a general predicate).

**Example**: Payroll/pension. "Office administrators are hourly employees with defined-benefit plans" can't be expressed by an over-constrained static model nor an underconstrained free-for-all. An **Employee Type** object (edited only by a superuser when policy changes) lives in the Knowledge Level; day-to-day **Employee** objects live in the operations level.

**Caution**: Use sparingly — indirection adds obscurity, configuring superusers become de-facto meta-programmers, and you must support every future configuration.

---

## Pluggable Component Framework

**What it is**: Distill an **Abstract Core** of interfaces and interactions, then build a framework (often a central hub) into which diverse implementations of those interfaces plug, and through which any application uses the components — provided it operates strictly through the Abstract Core's interfaces.

**When to use**: A very mature, deep, distilled model where multiple independently designed applications must interoperate on the same abstractions, and per-context translation is limiting integration.

**Structure**: High-level abstractions are shared across the system (the hub is an Abstract Core in a Shared Kernel); specialization lives in pluggable Modules, each possibly behind its own encapsulated Bounded Context.

**Example**: SEMATECH CIM Framework — abstract interfaces for MES concepts (e.g. Process Machine) plus a hosting protocol; a vendor's new machine ships a specialized implementation and plugs into any CIM application.

**Caution**: Very hard to apply — needs precise interfaces and a deep model. You can specialize implementations but can't change the Abstract Core without breaking every component, which roughly *freezes* refinement of the Core. "A Pluggable Component Framework should not be the first large-scale structure applied on a project, nor the second."

---

## How Restrictive Should a Structure Be?

Structures range from the very loose (System Metaphor) to the restrictive (Pluggable Component Framework). **Trade-off**: more restriction → more uniformity and easier interpretation, but less flexibility and possible impracticality across heterogeneous contexts. "Fight the temptation to build frameworks and regiment the implementation of the large-scale structure." The real contribution is conceptual coherence; **each rule should make development *easier***.

**Refactoring toward a fitting structure** — since the right structure only emerges from deep understanding, you must refactor it in over time. Control the cost via:
- **Minimalism** — start with a loose System Metaphor or a couple of Responsibility Layers; address only the most serious concerns
- **Communication & self-discipline** — the whole team must understand and follow it; put its terms in the Ubiquitous Language (loose structures decay without adherence — code/tests don't enforce them)
- A design that *already* has a structure is far easier to transform — even into a different kind
- **Distillation lightens the load** — removing mechanisms and Generic Subdomains from the Core leaves less to restructure

---

## Bringing the Strategy Together

### Combining Large-Scale Structures and Bounded Contexts

The three strategic principles — **Bounded Context, Distillation, Large-Scale Structure** — are complementary. A structure can live *within* one context (raising the complexity ceiling of a single unified model) or *span many* (organizing the whole Context Map). A legacy system that doesn't fit your layers needn't kill them — characterize where it fits (e.g. its Facade Services each map to one layer). Don't push so far that different structures organize every context — that erodes the structure's unifying value.

### Combining Large-Scale Structures and Distillation

They reinforce each other: the structure clarifies relationships within the Core Domain and between Generic Subdomains (e.g. layers make clear which Modules are Core). The structure itself **may be part of the Core Domain** — the insight that distinguishes the layers can be fundamental to the business problem.

### Assessment First

Before strategic design, start from an honest assessment. The questions:
1. Draw a **Context Map** — can you draw a consistent one, or are situations ambiguous?
2. **Language** — is there a Ubiquitous Language, rich enough to help development?
3. **What's important** — is the Core Domain identified? Can you write a Domain Vision Statement?
4. Does the **technology** work for or against Model-Driven Design?
5. Do developers have the necessary **technical skills**?
6. Are developers **knowledgeable about — and interested in — the domain**?

### Who Sets the Strategy?

Strategy handed down by an ivory-tower architecture team before development usually fails. Two workable styles:
- **Emergent structure from application development** — a self-disciplined team of strong communicators follows Evolving Order; an informal leader (often a hands-on coach) arbitrates. Across teams, an informal committee of representatives adopts/modifies/shelves options — works when teams are few, comparably skilled, and committed to coordinating.
- **Customer-focused architecture team** — a *peer* (not ivory-tower) team coordinates structures and context boundaries while emphasizing application development: members collaborate with developers and get their hands dirty.

### Six Essentials for Strategic Design Decision Making

- **Decisions must reach the entire team** — strategy nobody knows or follows is irrelevant; the developers' real *relationship* with the strategy matters more than bestowed authority
- **The decision process must absorb feedback** — the needed subtlety requires deep project/domain knowledge that only the application teams have; keep a tight feedback loop (e.g. rotate architects through application teams)
- **The plan must allow for evolution** — development is dynamic; decisions set in stone hobble the team. Evolving Order keeps the structure changing as insight deepens
- **Architecture teams must not siphon off all the best and brightest** — strong designers are needed on *every* application team, and domain knowledge is essential on any strategy team
- **Strategic design requires minimalism and humility** — even a slight ill fit gets in the way ("almost everything gets in the way of something"); ship only organizing principles pared to what significantly improves clarity
- **Objects are specialists; developers are generalists** — give each *object* a narrow responsibility, but don't carve up *people* the same way. A good project is "efficiently chaotic": architects write app code, everyone talks to everyone. Two kinds of design activity ≠ two kinds of people
