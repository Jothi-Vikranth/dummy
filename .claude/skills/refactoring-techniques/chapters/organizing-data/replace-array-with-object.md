# Replace Array with Object

*Organizing Data · refactoring.guru/replace-array-with-object*

**Problem** — You have an array holding various types of data, used like a numbered container for disparate values.

**Solution** — Replace the array with an object that has a separate named field for each element.

**Why**
- Arrays meant for homogeneous collections become error-prone when storing mixed data.
- Named fields are self-documenting; numbered indices are mysterious.

**How to**
1. Create a new class holding the array data as a public field initially.
2. Add a field in the original class to instantiate the new object.
3. Create descriptively named accessors for each array element; update code to use them.
4. Make the array private once all accessors exist.
5. Create private fields for each element and refactor accessors to use them.
6. Delete the array.

**Payoff**
- Associated behaviors can live in the new class.
- Class fields are far more documentable than array indices.
