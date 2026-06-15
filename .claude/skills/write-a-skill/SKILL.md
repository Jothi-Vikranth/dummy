---
name: write-a-skill
description: Create new agent skills with proper structure, progressive disclosure, and bundled resources. Supports building skills from scratch or by extracting knowledge from PDF books/manuals. Use when user wants to create, write, or build a new skill, or asks to "turn this book into a skill" / "make a skill from this PDF".
---

# Writing Skills

## Entry Points

Detect the source before starting:

- **From scratch** → go to [Standard Workflow](#standard-workflow)
- **From a PDF book/manual** → go to [PDF-to-Skill Workflow](#pdf-to-skill-workflow)
- **Unclear** → ask: "Are you building this from scratch, or extracting from a reference document?"

---

## Standard Workflow

1. **Gather requirements** — ask the user:
   - What task/domain does the skill cover?
   - What specific use cases should it handle?
   - Does it need executable scripts or just instructions?
   - Any reference materials to include?

2. **Draft the skill** — create:
   - `SKILL.md` with concise instructions
   - Additional reference files if content exceeds 500 lines
   - Utility scripts if deterministic operations needed

3. **Review with user** — present draft and confirm coverage.

---

## PDF-to-Skill Workflow

Use this when the user provides a PDF book, manual, or reference document.

### Step 1: Inventory the PDF

Invoke the **`pdf-reader`** agent to:

- Extract the table of contents and chapter structure
- Identify total page count and major sections
- Surface any embedded diagrams, tables, or code samples
- Return a structural map (not full text yet)

**Output**: a high-level outline of the source material.

### Step 2: Scope the Skill via `/grill-me`

Invoke **`/grill-me`** to interrogate the user. The grilling must cover:

- **Audience**: Who will use this skill? (beginner/expert agent context)
- **Scope boundary**: Which chapters/sections are in vs. out?
- **Depth**: Conceptual overview, practical recipes, or full reference?
- **Trigger conditions**: What user requests should activate this skill?
- **Action types**: Does the skill need to _do_ things (scripts) or _explain_ things (instructions)?
- **Failure modes**: What should the skill explicitly _not_ attempt?

Do not proceed until grilling produces a written scope statement.

### Step 3: Extract Content from PDF

Re-invoke `pdf-reader` with the scoped chapter list. For each in-scope chapter:

- Pull key concepts, definitions, and procedures
- Extract reproducible examples and decision rules
- Skip narrative, history, and anecdotes unless explicitly in scope

### Step 4: Structure with Progressive Disclosure

Map extracted content to files using this hierarchy:

| Content type                                          | Destination           |
| ----------------------------------------------------- | --------------------- |
| Triggers, quick-start, top 3-5 workflows              | `SKILL.md`            |
| Detailed procedures, edge cases                       | `REFERENCE.md`        |
| Worked examples from the book                         | `EXAMPLES.md`         |
| Per-domain deep dives (if book has distinct sections) | `chapters/<topic>.md` |
| Deterministic operations (formulas, validators)       | `scripts/`            |

**Rule**: `SKILL.md` stays under 100 lines regardless of book size. Everything else loads on demand.

### Step 5: Attribution & Review

- Add a `## Source` section in `SKILL.md` citing the book (title, author, edition)
- Run the [Review Checklist](#review-checklist)
- Present to user with chapter-to-file mapping for confirmation

---

## Skill Structure

skill-name/
├── SKILL.md # Main instructions (required, <100 lines)
├── REFERENCE.md # Detailed docs (if needed)
├── EXAMPLES.md # Usage examples (if needed)
├── chapters/ # Per-topic deep dives (PDF-sourced skills)
│ └── topic.md
└── scripts/ # Utility scripts (if needed)
└── helper.js

## SKILL.md Template

```md
---
name: skill-name
description: Brief description of capability. Use when [specific triggers].
---

# Skill Name

## Quick start

[Minimal working example]

## Workflows

[Step-by-step processes with checklists]

## Advanced features

[Link to separate files: See REFERENCE.md]

## Source (if PDF-derived)

Based on [Book Title] by [Author], [Edition].
```

## Description Requirements

The description is **the only thing the agent sees** when deciding which skill to load.

**Goal**: tell the agent (1) what the skill does, (2) when to trigger it.

**Format**:

- Max 1024 chars
- Third person
- First sentence: what it does
- Second sentence: "Use when [specific triggers]"

**Good**: `Extract text and tables from PDF files, fill forms, merge documents. Use when working with PDF files or when user mentions PDFs, forms, or document extraction.`

**Bad**: `Helps with documents.`

## When to Add Scripts

Add utility scripts when:

- Operation is deterministic (validation, formatting, calculations from the book)
- Same code would be generated repeatedly
- Errors need explicit handling

## When to Split Files

Split when:

- SKILL.md exceeds 100 lines
- Content has distinct domains
- Advanced features are rarely needed
- **PDF-sourced**: each major book section ≥ 200 lines of extracted content

## Review Checklist

After drafting, verify:

- [ ] Description includes triggers ("Use when...")
- [ ] SKILL.md under 100 lines
- [ ] No time-sensitive info
- [ ] Consistent terminology with source material
- [ ] Concrete examples included
- [ ] References one level deep
- [ ] **PDF-sourced**: scope statement from `/grill-me` matches final coverage
- [ ] **PDF-sourced**: source attribution present
