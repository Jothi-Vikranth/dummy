---
name: trim-docstring
description: Trim a function's docstring to be concise — drop external doc references (CONTEXT.md, ADRs, design plans), remove verbose prose and `None` placeholders, keep the imperative one-line summary plus terse Args/Returns/Raises entries following the project template. Use when the user asks to trim, tighten, shorten, or simplify a docstring, or says one is too verbose.
argument-hint: "<file-path> <function-or-method-name>"
---

# Trim Docstring

## Args

Two positional args from `$ARGUMENTS`:

1. **File path** — absolute, or relative to repo root.
2. **Function or method name** — match the `def` exactly. For methods inside a class, the bare method name is fine; ask if ambiguous.

## Steps

1. **Read** the file.
2. **Locate** the `def <name>(...):` line. If multiple matches, ask which one.
3. **Extract** the existing docstring (triple-quoted block immediately under the signature).
4. **Rewrite** following the rules below.
5. **Edit** the file in place — replace the old docstring with the trimmed one. Preserve indentation.

## Rewrite rules

Keep:

- One-line summary, imperative mood, ends with a period, ≤ 90 chars.
- An optional 1–2 sentence context block, only if the summary cannot carry the meaning.
- `Args` / `Returns` / `Raises` sections — each entry on one line where possible, `name: what; constraint` format.
- Backticks around code identifiers (`None`, types, arg names, sentinel values).

Drop:

- References to external docs: `CONTEXT.md §X`, `ADR-NNNN`, `UBIQUITOUS_LANGUAGE.md`, design plans, "see docs/...", "per the spec".
- Restatements of code the reader can see in the body.
- Multi-paragraph rationale, motivation, or history.
- `None` placeholders — omit the whole section instead of writing "None".
- Examples — unless the function is non-obvious _and_ the example replaces 3+ lines of prose.

## Before / after

Before:

```python
def resolve_operand(node, ctx):
    """Resolve an operand AST node into a runtime value.

    This function implements the dispatch documented in CONTEXT.md §7
    and ADR-0042. It handles every operand variant (SCALAR, SERIES_OPS,
    MATH, ACCOUNT, POSITION, INSTRUMENT) by routing to the appropriate
    handler defined in the resolver module.

    Args:
        node: The operand node. Must be a valid OperandNode as defined
            in the parser's AST module — see docs/parser/ast.md for the
            full structure.
        ctx: The evaluation context; carries the current bar, RunState,
            and feed handle. See CONTEXT.md §3 for context lifecycle.

    Returns:
        The resolved value, either a scalar float or a series-like
        object. Returns None on miss, signaling the caller to skip
        this predicate.

    Raises:
        None.
    """
```

After:

```python
def resolve_operand(node, ctx):
    """Resolve an operand AST node into a runtime value.

    Dispatches by operand variant (SCALAR, SERIES_OPS, MATH, ACCOUNT,
    POSITION, INSTRUMENT).

    Args:
        node: operand AST node; variant determines dispatch.
        ctx: evaluation context; carries the current bar, `RunState`,
            and feed handle.

    Returns:
        Scalar `float` or series-like value. `None` on miss — caller
        skips the predicate.
    """
```

## Edge cases

- **No docstring**: report it and stop — this skill trims, it doesn't author.
- **Already terse**: report "nothing to trim" with the current line count and stop.
- **Multiple matches**: ask which `def <name>` to target before editing.
- **Method on a class**: works the same; locate the indented `def` under the class.
