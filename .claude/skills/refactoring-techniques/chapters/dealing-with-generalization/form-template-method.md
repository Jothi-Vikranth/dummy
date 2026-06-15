# Form Template Method

*Dealing with Generalization · refactoring.guru/form-template-method*

**Problem** — Your subclasses implement algorithms that contain similar steps in the same order.

**Solution** — Move the algorithm structure and the identical steps to a superclass, leaving the differing steps implemented in the subclasses.

**Why**
- Parallel subclass development by different developers causes duplication and maintenance pain.
- Changes otherwise must be replicated across all subclasses.

**How to**
1. Split the algorithm into constituent parts as separate methods via **Extract Method**.
2. Move identical methods to the superclass via **Pull Up Method**.
3. Rename the non-similar methods consistently via **Rename Method**.
4. Move the non-similar method signatures up as abstract methods via **Pull Up Method**.
5. Pull up the main algorithm method to the superclass; it now calls both the real and abstract step methods.

**Payoff**
- Eliminates duplication at a higher level of abstraction than plain copy-paste.
- Exemplifies the Open/Closed Principle — new algorithm versions need only a new subclass, no edits to existing code.
