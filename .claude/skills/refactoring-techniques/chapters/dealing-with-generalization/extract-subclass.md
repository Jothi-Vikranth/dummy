# Extract Subclass

*Dealing with Generalization · refactoring.guru/extract-subclass*

**Problem** — A class has features that are used only in certain cases.

**Solution** — Create a subclass and use it in those cases.

**Why**
- The main class carries methods and fields for a rare use case; a subclass is more appropriate than a fully separate class.

**How to**
1. Create a new subclass from the class of interest.
2. If needed, add a constructor with the necessary parameters that calls the parent constructor.
3. Replace parent constructor calls with subclass constructor calls where the subclass functionality is needed.
4. Move the relevant methods and fields down via **Push Down Method** and **Push Down Field** (methods first).
5. Delete old control fields by using polymorphism to replace the conditional logic.

**Payoff**
- Fast, easy way to create a subclass.
- Can spawn several subclasses if the main class implements more than one special case.

**Watch out** — Inheritance struggles when you need to split along multiple independent axes at once (e.g. dog size and fur type); prefer composition (Strategy pattern) by plugging component objects into fields.
