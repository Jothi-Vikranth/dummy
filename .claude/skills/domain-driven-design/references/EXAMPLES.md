# Worked Example: The Cargo Shipping System

The book's flagship demonstration (Chapter 7, "Using the Language: An Extended Example") of how the tactical patterns combine on one problem. Use this as a template for *how* to reason from requirements → model → aggregates → repositories → refactoring.

## The domain

Software for a cargo shipping company, with three functions:
1. **Track** cargo handling
2. **Book** cargo in advance
3. **Invoice** customers automatically when cargo reaches a handling point

The **application layer** holds three thin coordinators — Tracking Query, Booking Application, Incident Logging Application — that ask questions but delegate the answers to the domain layer.

## Core model objects

| Object | Role |
|---|---|
| **Cargo** | the thing being shipped and tracked |
| **Delivery Specification** | the delivery *goal* (destination + arrival date); follows the **Specification** pattern |
| **Itinerary** | the planned route that should satisfy the Delivery Specification |
| **Delivery History** | what *actually* happened; can compute current location |
| **Carrier Movement** | one trip by one Carrier between Locations |
| **Handling Event** | a discrete action: load, unload, customs clearance |
| **Customer** | involved via **Roles**: shipper, receiver, payer |
| **Location** | a place in the network |

## Entities vs. Value Objects (and why)

**Entities** — need identity tracked through a lifecycle:
- **Cargo** (two identical crates must be distinguishable → tracking ID)
- **Customer** (existing company-assigned ID)
- **Handling Event** (identified by Cargo ID + completion time + type)
- **Carrier Movement** (schedule code), **Location** (internal ID)
- **Delivery History** — an Entity, but with *no identity of its own*: it borrows identity from its one-to-one Cargo

**Value Objects** — defined by attributes, shareable:
- **Delivery Specification** — doesn't depend on its Cargo; two cargoes headed to the same place can share one
- **Role**, timestamps, names

## Designing associations (capture domain insight by constraining)

- **No** Customer → Cargo reference (a Customer plays roles across many objects; find cargoes by *query* instead)
- Handling Event → Carrier Movement **only**, not back (the business tracks cargo, not ship inventory) → reduces to a simple object reference
- One deliberate circular reference remains: Cargo → Delivery History → Handling Events → Cargo

## Aggregate boundaries

- **Customer**, **Location**, **Carrier Movement** — each its own Aggregate root (shared by many cargoes)
- **Cargo** — root that sweeps in **Delivery History** (no direct global access; derived identity) and **Delivery Specification** (a Value Object)
- **Handling Event** — its *own* Aggregate root, because handling activity has meaning apart from the Cargo (e.g. "what's loaded on this Carrier Movement?")

## Repositories (only for Aggregate roots)

Selected by working *back from requirements*:
- **Customer Repository**, **Location Repository** — for booking
- **Carrier Movement Repository**, **Cargo Repository** — for activity logging
- Initially **no** Handling Event Repository (Delivery History held an in-memory collection; no requirement yet to list a movement's cargo)

## Pause for Refactoring — the key insight

Adding a Handling Event forced an update to Delivery History's collection, dragging the **whole Cargo Aggregate into the transaction** and causing contention — but event logging must be quick and contention-free.

**Refactor**: replace Delivery History's collection with a *query*, and add a **Handling Event Repository**. Now events insert without touching the Cargo Aggregate; Delivery History loses all persistent state and is derived on demand; the circular reference becomes trivial.

> The crucial lesson: these were "degrees of freedom *within the same model*." Modeling Values, Entities, and Aggregates well kept the impact of this change **encapsulated inside the Cargo boundary** — no ripple across the system.

## Modules

Rejected packaging-by-pattern (all Entities together, all Value Objects together) — that gives low cohesion, high coupling, and "tells the story of what the developer was reading," not of shipping. Chose Modules around broad **domain concepts** (Customer/sales, Shipping/operations, Billing/back office) whose names feed the Ubiquitous Language.

## New feature: Allocation Checking (Anticorruption Layer in action)

Booking must check requests against yield-management allocations held in a *separate* Sales Management System. Rather than couple to that system's design:

1. Introduce an **Allocation Checker** as an **Anticorruption Layer** (a Facade) exposing Services in *our* model's terms
2. Enrich the model with an **Enterprise Segment** Value Object (an analysis pattern — dimensions for breaking down the business), derived per Cargo
3. The Allocation Checker translates between Enterprise Segments and the external system's category keywords; the Cargo Repository answers count-by-segment queries
4. Push the booking *rule* and segment derivation **out of the Booking Application and into the domain** (enforcing rules is a domain, not application, responsibility)

**Result**: changes in the external system ripple only as far as the Allocation Checker.

---

**Patterns demonstrated**: Entity, Value Object, Aggregate, Repository, Specification, Service, Module, Anticorruption Layer, and refactoring toward deeper insight — all reinforcing one another. See `02_tactical_patterns.md`, `04_strategic_design.md`, and `03_refactoring.md` for each pattern in isolation.
