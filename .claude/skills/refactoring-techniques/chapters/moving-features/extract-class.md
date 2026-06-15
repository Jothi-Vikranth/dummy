# Extract Class

*Moving Features between Objects · refactoring.guru/extract-class*

**Problem** — One class is doing the work of two; responsibilities have accumulated and the class is hard to manage.

**Solution** — Create a new class and move the fields and methods handling one distinct responsibility into it.

**Why**
- Classes drift into extra responsibilities as programs grow.
- Multiple responsibilities raise the risk of breaking unrelated behavior when editing.
- Keeps each class's purpose clear and understandable.

**How to**
1. Decide which responsibility to split out.
2. Create a new class for that functionality.
3. Establish a link between old and new classes, preferably one-directional.
4. Use **Move Field** and **Move Method** to transfer members, starting with private ones.
5. Test after each move.
6. Rename classes to reflect their now-narrower roles.
7. Decide whether the new class should be public or private based on safety needs.

**Payoff**
- Honors the Single Responsibility Principle.
- More obvious, understandable code.
- Single-responsibility classes are more reliable and change-tolerant.

**Watch out** — Over-applying scatters logic across too many tiny classes; correct with **Inline Class**.
