# Introduce Local Extension

*Moving Features between Objects · refactoring.guru/introduce-local-extension*

**Problem** — A utility class lacks several methods you need, and you can't add them directly (e.g., third-party library).

**Solution** — Create a new class containing those methods, made either a subclass or a wrapper of the utility class.

**Why**
- You can't add the methods to the original class.
- Two implementation paths with different tradeoffs: subclassing is simpler but may be blocked by `final`; wrapping is more flexible but adds maintenance for delegation.

**How to**
1. Create the extension class, either by subclassing or by wrapping with a delegation field.
2. Implement a constructor matching the utility class's parameters.
3. Add an alternative constructor that accepts an existing utility-class instance.
4. Add the new methods, migrating any **foreign methods** into the extension.
5. Replace utility-class usage with the extension where relevant.

**Payoff**
- Separates extended functionality from client classes.
- Improves cohesion and reusability.
- Avoids cluttering clients with foreign methods.

**Watch out** — The wrapper approach requires extra maintenance to keep delegation methods in sync with the wrapped class.
