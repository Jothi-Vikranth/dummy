# Replace Magic Number with Symbolic Constant

*Organizing Data · refactoring.guru/replace-magic-number-with-symbolic-constant*

**Problem** — Code contains numeric literals whose meaning is unclear, hindering comprehension and maintenance.

**Solution** — Replace the number with a named constant whose name explains its meaning.

**Why**
- The constant documents what the value means.
- Updating one constant is safer than editing scattered identical numbers.
- Reduces duplication, especially for long values.

**How to**
1. Create a constant and assign the magic number to it.
2. Locate all occurrences of that magic number.
3. For each occurrence, verify it serves the constant's purpose before replacing.

**Payoff**
- Clarifies intent through descriptive naming.
- Safer than blind find-and-replace.
- Eliminates confusion when identical numbers serve different purposes.

**Watch out** — Not every number needs replacing; obvious ones (e.g. loop counter `i = 0`) are fine. Numbers used as type codes should instead use **Replace Type Code with Class / Subclasses / State-Strategy**.
