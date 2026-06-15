# Couplers

All smells here contribute to excessive coupling between classes — or show what happens when coupling is replaced by excessive delegation.

Smells in this family: Feature Envy, Inappropriate Intimacy, Message Chains, Middle Man, Incomplete Library Class.

---

## Feature Envy

**Signs and Symptoms**
- A method accesses the data of another object more than its own data.

**Reasons for the Problem**
Often appears after fields are moved to a data class but the operations on that data were left behind.

**Treatment**
- **Move Method** — if a method clearly belongs in another class, move it whole.
- **Extract Method** — if only part of a method accesses the other object's data, extract that part first, then move it.

**Payoff**
- Less code duplication (data handling lives in one central place).
- Better organization (methods sit next to the data they use).

**When to Ignore**
- Sometimes behavior is purposely kept separate from the data — e.g. to change behavior dynamically (Strategy, Visitor, and similar patterns).

---

## Inappropriate Intimacy

**Signs and Symptoms**
- One class uses the internal fields and methods of another class.

**Reasons for the Problem**
Classes that spend too much time together. Good classes know as little about each other as possible — they're easier to maintain and reuse.

**Treatment**
- **Move Method** / **Move Field** — move the parts of one class into the class that actually uses them (only if the original truly doesn't need them).
- **Extract Class** / **Hide Delegate** — place shared code in an intermediary so a class no longer interacts with the other directly.
- **Change Bidirectional Association to Unidirectional** — if the classes are mutually interdependent.
- **Replace Delegation with Inheritance** — if the intimacy is between a subclass and its superclass.

**Payoff**
- Improves code organization.
- Simplifies support and code reuse.

---

## Message Chains

**Signs and Symptoms**
- A series of calls like `a.b().c().d()`.

**Reasons for the Problem**
The client asks one object for another, which asks for another, and so on. The client becomes dependent on navigating the class structure; any change to those relationships forces the client to change.

**Treatment**
- **Hide Delegate** — to break the chain.
- **Extract Method** + **Move Method** — sometimes it's better to ask why the end object is used; extract that functionality and move it to the start of the chain.

**Payoff**
- Reduces dependencies between the classes in the chain.
- Reduces bloat.

**When to Ignore**
- Overly aggressive delegate-hiding produces code where it's hard to see where functionality actually lives — i.e. don't create a Middle Man instead.

---

## Middle Man

**Signs and Symptoms**
- A class performs only one action: delegating work to another class. Why does it exist?

**Reasons for the Problem**
Can result from overzealous removal of Message Chains, or from a class's useful work being gradually moved elsewhere until only an empty delegating shell remains.

**Treatment**
- **Remove Middle Man** — talk to the delegate directly when a class mostly just delegates.

**Payoff**
- Less bloated code.

**When to Ignore**
Don't delete a middle man created for a reason:
- It may exist to avoid interclass dependencies.
- Some design patterns create a middle man on purpose (e.g. Proxy, Decorator).

---

## Incomplete Library Class

**Signs and Symptoms**
- A library stops meeting your needs, and you can't change it because it's read-only.

**Reasons for the Problem**
The library author didn't provide a feature you need, or refused to implement it.

**Treatment**
- **Introduce Foreign Method** — add a few methods to a client class while keeping them there.
- **Introduce Local Extension** — for big changes; wrap the library class in a subclass or wrapper that adds the methods.

**Payoff**
- Reduces code duplication — piggy-back on an existing library instead of writing your own from scratch.

**When to Ignore**
- Extending a library generates extra work if changes to the library would force changes in your code.
