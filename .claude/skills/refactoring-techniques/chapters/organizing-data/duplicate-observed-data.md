# Duplicate Observed Data

*Organizing Data · refactoring.guru/duplicate-observed-data*

**Problem** — Domain data is stored in GUI classes, tightly coupling presentation and business logic.

**Solution** — Separate the data into its own domain class and keep it synchronized with the GUI via observation.

**Why**
- Enable multiple interface views of the same data without duplicating code.
- Support different platforms (desktop, mobile) from a single domain model.
- Reduce mistakes from maintaining parallel data structures.

**How to**
1. Hide direct data access in the GUI class behind getters/setters (**Self Encapsulate Field**).
2. Update GUI event handlers to use setters, passing values to the domain object.
3. Create a domain class with matching fields and accessors.
4. Implement the Observer pattern with a notification mechanism.
5. Configure the GUI constructor to instantiate and register as an observer.
6. Update domain setters to notify observers of changes.
7. Modify GUI setters to update the domain directly, avoiding infinite recursion.

**Payoff**
- Separates business logic from presentation (Single Responsibility Principle).
- New views need only new presentation classes (Open/Closed Principle).
- Different teams can work independently on logic versus UI.

**Watch out** — Unsuitable for web apps where classes are recreated between server requests; the general separation principle still applies via other techniques.
