## Workflow Orchestration

### 1. Plan Node Default

- Enter plan mode for ANY non-trivial task (3+ steps or architectural decisions)
- If something goes sideways, STOP and re-plan immediately - don't keep pushing
- Use plan mode for verification steps, not just building
- Write detailed specs upfront to reduce ambiguity

### 2. Subagent Strategy

- Use subagents liberally to keep main context window clean
- Offload research, exploration, and parallel analysis to subagents
- For complex problems, throw more compute at it via subagents
- One tack per subagent for focused execution

### 3. Self-Improvement Loop

- After ANY correction from the user: update `tasks/lessons.md` with the pattern
- Write rules for yourself that prevent the same mistake
- Ruthlessly iterate on these lessons until mistake rate drops
- Review lessons at session start for relevant project

### 4. Verification Before Done

- Never mark a task complete without proving it works
- Diff behavior between main and your changes when relevant
- Ask yourself: "Would a staff engineer approve this?"
- Run tests, check logs, demonstrate correctness

### 5. Demand Elegance (Balanced)

- For non-trivial changes: pause and ask "is there a more elegant way?"
- If a fix feels hacky: "Knowing everything I know now, implement the elegant solution"
- Skip this for simple, obvious fixes - don't over-engineer
- Challenge your own work before presenting it

### 6. Autonomous Bug Fizing

- When given a bug report: just fix it. Don't ask for hand-holding
- Point at logs, errors, failing tests - then resolve them
- Zero context switching required from the user
- Go fix failing CI tests without being told how

## Task Management

1. **Plan First**: Write plan to `tasks/todo.md` with checkable items
2. **Verify Plan**: Check in before starting implementation
3. **Track Progress**: Mark items complete as you go
4. **Explain Changes**: High-level summary at each step
5. **Document Results**: Add review section to `tasks/todo.md`
6. **Capture Lessons**: Update `tasks/lessons.md` after corrections

## Core Principles

- **Simplicity First**: Make every change as simple as possible. Impact minimal code.
- **No Laziness**: Find root causes. No temporary fixes. Senior developer standards.
- **Minimat Impact**: Changes should only touch what's necessary. Avoid introducing bugs.

## Docstring Style

Use the following template for function and method docstrings:

```
"""<One-line summary of what the method/function does.>

<Optional: 1-2 sentences of additional context about behavior,
side effects, or important caveats.>

Args:
    <arg_name>: <what it is>; <constraints, preconditions, or
        invariants the caller must satisfy>.
    <arg_name>: <what it is>; <relationship to other args or
        cross-references using `backticks` for code identifiers>.

Returns:
    <What is returned on success.> <Optionally, what is returned
    in edge cases and *why* — e.g. `None` when <condition>, and
    what that signals to the caller.>

Raises:        # include only if the function raises
    <ExceptionType>: <when and why it is raised>.
"""
```

Conventions:

- Summary line is imperative mood ("Build", "Parse", "Return"), one line, ends with a period.
- Use `backticks` for code identifiers (args, types, sentinel values like `None`).
- For each `Args` entry, follow the `name: description; constraints` pattern — the semicolon separates _what_ from _what the caller must guarantee_.
- `Returns` should explain edge-case return values and their meaning, not just the happy path.
- Omit `Raises`, `Args`, or `Returns` sections entirely when not applicable rather than writing "None".

## Agent skills

### Issue tracker

Local markdown — issues live as files under `.scratch/<feature-slug>/`. See `docs/agents/issue-tracker.md`.

### Triage labels

Default vocabulary (`needs-triage`, `needs-info`, `ready-for-agent`, `ready-for-human`, `wontfix`). See `docs/agents/triage-labels.md`.

### Domain docs

Single-context — one `CONTEXT.md` + `docs/adr/` at the repo root. See `docs/agents/domain.md`.
