# Format Specification — `About.md`

This is the house style for this project's repository overview. Preserve the skeleton exactly; vary only the facts.

## Overall shape

| Property | Value |
|---|---|
| Location | `About.md` at repo root |
| H1 | `# About This Repository` |
| Length | 60–140 lines while the repo is a scaffold; expand only with verified facts |
| Frontmatter | none |
| Heading depth | H1, H2 only, plus H3 subsections |
| Section separators | `---` on its own line |
| Paragraph wrap | none — one line per paragraph |
| Lists | `-` bullets, bold lead-in when the bullet names a category |
| Tables | pipe tables with `|---|---|` separator; paths in backticks |
| Tone | factual, third-person, slightly dry; no marketing language |
| Closing | a paragraph beginning `In short:` |

## Skeleton

````markdown
# About This Repository

<1–2 paragraph intro: what this repository is, what it is not, and how it is used. Bold the key phrase, name `raw/`, `wiki/`, `outputs/`, `UNIVERSAL.md`, and `[[wikilinks]]`.>

---

## Core Architecture

<one-sentence framing>

```
raw/  ──(LLM ingest)──►  wiki/  ──(LLM synthesis)──►  outputs/
  │                         │
  │ immutable sources       │ generated articles
  │ read-only               │ YAML frontmatter + wikilinks
  └──────────── cited by ────────────────────────────┘
```

| Layer | Rule | Purpose |
|-------|------|---------|
| `raw/` | **Never modify** | ... |
| `wiki/` | LLM-generated | ... |
| `outputs/` | Disposable | ... |
| `UNIVERSAL.md` | Source of truth | ... |

---

## Directory Map

| Path | What it is |
|------|------------|
| `raw/` | ... |
| `wiki/` | ... |
| `wiki/index.md` | ... |
| `wiki/log.md` | ... |
| `wiki/sources/` | ... |
| `outputs/` | ... |
| `docs/` | ... |
| `.opencode/skills/` | ... |

### Supporting files

| File | Role |
|------|------|
| `UNIVERSAL.md` | ... |
| `README.md` | ... |
| `makefile` | ... |
| `Wiki-LLM.code-workspace` | ... |
| `About.md` | ... |

---

## Content Domains

<one-sentence framing. If `raw/` is absent, say so directly.>

**Ingested into the wiki:**

- <Domain or `none — wiki/ is not initialized`>
- ...

**Present in `raw/` but not yet turned into wiki articles:**

- <Domain or `none — raw/ is not initialized`>
- ...

---

## Wiki Article Conventions

<one-sentence framing from `UNIVERSAL.md` and the installed skills>

```markdown
---
title: Example Concept
type: concept
sources:
  - raw/path/to/source.md
related:
  - "[[related-concept]]"
created: YYYY-MM-DD
updated: YYYY-MM-DD
confidence: medium
---

# Example Concept

A 2–3 sentence summary of the concept.

## Key Points

- ...

## Sources

- `raw/path/to/source.md`

## Related Concepts

- [[related-concept]]
```

Rules from `UNIVERSAL.md`:

1. YAML frontmatter with `title`, `type`, `sources`, `related`, `created`, `updated`, `confidence`.
2. A brief 2–3 sentence summary at the top.
3. Cross-references use `[[double bracket]]` wikilinks.
4. A `## Sources` section linking back to `raw/` documents.
5. Update `wiki/index.md` and `wiki/log.md` whenever an article is created or changed.
6. `raw/` is read-only.

Optional compatible fields: `tags`, `last_updated`.

Workflows:

- **Ingest** — read a `raw/` source → discuss takeaways → write a source summary and concept pages → update the index → append to `wiki/log.md`
- **Query** — read `wiki/index.md` → read relevant pages → synthesize with citations → optionally save a new page
- **Lint** — scan for contradictions, orphan pages, missing concepts, and stale claims → write reports under `outputs/`

---

## Tooling & Automation

### OpenCode prompts

<framing; quote the real, current target bodies>

```make
MODEL=opencode/big-pickle

about:
	opencode run --model $(MODEL) "@repo-about Update About.md from the current repository state."
init:
	opencode run --model $(MODEL) "@wiki-init Initialize this wiki project for first-time setup."
lint:
	opencode run --model $(MODEL) "@wiki-lint Audit the wiki for formatting, reference, and freshness issues."
setup: init update lint salt
update:
	opencode run --model $(MODEL) "@wiki-update Update the wiki with data added since the prior update or initialization."
```

- `make about` — regenerates this document via `@repo-about`.
- `make init` — scaffolds the canonical wiki structure via `@wiki-init`.
- `make lint` — audits the wiki via `@wiki-lint`.
- `make setup` — runs init, update, lint, and the structure diagram.
- `make update` — ingests new `raw/` data via `@wiki-update`.

### Installed skills

| Skill ID | Purpose |
|----------|---------|
| `repo-about` | Maintains `About.md` |
| `wiki-init` | Initializes canonical structure |
| `wiki-update` | Incremental ingestion from `raw/` |
| `wiki-lint` | Health audit of formatting, references, and freshness |

### Obsidian

<one paragraph on vault configuration, or say that no `.obsidian/` configuration is present and pages are intended as Markdown with wikilinks>

### Version control

<one honest paragraph on whether the workspace is a Git repository and its commit state>

---

## Current State

- **Wiki state**: <not initialized | N files, ~W words, breakdown>
- **Raw sources**: <absent | N files and extension breakdown>
- **Outputs**: <absent | currently empty | N generated files>
- **Conventions**: <`UNIVERSAL.md` conflict(s), if any; note skill-implemented convention>
- **Automation**: <N installed skills and whether `make` targets are wired>
- **Version control**: <not a git repo | branch and commit state>
- **About document**: <created | updated; sections that changed>

In short: <one-sentence verdict: what works, what is missing, and the next sensible action>.
````

## Section guidance

### Intro (before the first `---`)

Two short paragraphs. The first defines the project and its layers in one breath — bold the key phrase (`**LLM-maintained research wiki**`), name `raw/`, `wiki/`, `outputs/`, and `UNIVERSAL.md`, and mention `[[wikilinks]]`. The second says what the repo is *not*: not an application, no build system or test suite, workflows executed through the [OpenCode](https://opencode.ai/docs/cli/) CLI.

### Core Architecture

The ASCII diagram is part of the format, not decoration. Keep it in a bare fenced block, under ~60 characters wide, showing the `raw → wiki → output` flow and the citation relationship. Beneath it, a four-row table with exactly the columns `Layer`, `Rule`, `Purpose`. The `raw/` rule is bolded: `**Never modify**`.

### Directory Map

One row per top-level directory or notable path. Report absence directly (`not initialized`) rather than inventing contents. `wiki/index.md` is the canonical master catalog and `outputs/` is the canonical output directory; if residual legacy paths appear, report them as drift in Current State. Then an H3 `### Supporting files` table for root-level files.

### Content Domains

Two bold-labelled groups: what is **ingested into the wiki**, and what is **present in `raw/` but not yet turned into wiki articles**. If either layer is absent, say so explicitly. Do not infer domains from `README.md` examples; examples are prompts, not content inventory.

### Wiki Article Conventions

Show the canonical frontmatter used by the installed skills, followed by the rules and workflows from `UNIVERSAL.md`. If `UNIVERSAL.md` contains an older short schema (`tags`, `last_updated`), list it as optional compatible fields, not as a second competing requirement.

### Tooling & Automation

Quote the current `makefile` targets in a fenced `make` block and explain each in a bullet. List installed skill IDs from `.opencode/skills/`. For Obsidian, report actual `.obsidian/` configuration or its absence. For version control, report the real Git state; if the workspace is not a repo, say that plainly.

### Current State

A bulleted ledger of live metrics, then a final `In short:` paragraph. Each bullet leads with a bold number or status. Cross-check every figure against the inventories gathered earlier.

## Style conventions

- **Bold** on first use of a concept or project name; bold on the status word in a bullet (`**Not initialized**`, `**Currently empty**`).
- Backticks for every literal path, filename, command, or target: `raw/`, `make about`, `wiki/index.md`.
- Paths in tables are always backticked, including directory names with trailing slashes (`wiki/sources/`).
- Italics only for work titles or emphasis inside prose.
- Em dash `—` for asides and bullet lead-ins; en dash `–` for numeric ranges (`2–3 sentence`, `60–140 lines`).
- Approximations carry `~`; exact counts do not.
- Parentheses carry breakdowns: `(~4,300 words)`, `(8 Markdown, 4 PDFs)`.
- Never write "I", "we", or "you"; address the reader only in imperatives inside the article template.
- No hedging like "seems" or "appears" — measure or omit.
