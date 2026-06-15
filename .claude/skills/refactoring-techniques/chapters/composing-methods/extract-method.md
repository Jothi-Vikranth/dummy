# Extract Method

*Composing Methods · refactoring.guru/extract-method*

**Problem** — You have a code fragment that can be grouped together.

**Solution** — Move this code to a separate new method (or function) and replace the old code with a call to the method.

**Why**
- Long methods are hard to comprehend; a named extraction clarifies purpose.
- Identifies and eliminates duplicated code.
- Isolates independent sections, reducing the likelihood of errors.

**How to**
1. Create a new method with a self-evident, descriptive name.
2. Copy the fragment to the new method; delete it from the original spot and insert a call.
3. Pass previously-declared variables that the fragment needs as parameters.
4. Return any modified local variables whose changed values are needed later in the original method.

**Payoff** — More readable code (name the method for its purpose), less duplication via reuse, better error isolation.
