# Replace Parameter with Explicit Methods

*Simplifying Method Calls · refactoring.guru/replace-parameter-with-explicit-methods*

**Problem** — A method runs different code in different branches depending on the value of a parameter.

**Solution** — Extract each variant into its own method and call those directly.

**Why**
- Methods with parameter-dependent branches grow massive.
- Explicit names like `setHeight()` read better than `setValue("height", value)`.

**How to**
1. Create a separate method for each variant of the parameter value.
2. Replace each call to the original method with a call to the appropriate new method.
3. Delete the original parameterized method once no calls remain.

**Payoff** — Improved readability and self-documenting intent through explicit method names.

**Watch out** — Skip it when the method rarely changes and new variants aren't added often.
