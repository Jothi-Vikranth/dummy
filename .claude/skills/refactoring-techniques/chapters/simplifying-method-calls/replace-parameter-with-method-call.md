# Replace Parameter with Method Call

*Simplifying Method Calls · refactoring.guru/replace-parameter-with-method-call*

**Problem** — A method passes in a value it obtained from a query, when the receiving method could call that query itself.

**Solution** — Drop the parameter and place the query call inside the method body.

**Why**
- Long parameter lists are hard to understand.
- Cascading value calculations are hard to follow.
- Parameters added for anticipated future needs often never materialize.

**How to**
1. Verify the value-getting code doesn't depend on the current method's parameters.
2. Use **Extract Method** if that code is more than a single call.
3. Replace the parameter's uses in the method body with direct query calls.
4. Apply **Remove Parameter** to drop the now-unused parameter.

**Payoff** — Fewer parameters and simpler calls; removes speculative parameters.

**Watch out** — A future requirement may force re-introducing the parameter, requiring a method rewrite.
