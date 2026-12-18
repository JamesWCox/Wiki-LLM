---
name: Repository About Doc
description: Regenerate or update the root About.md repository overview in its established house style. Use when the user asks to refresh, rewrite, or extend "About.md", explain this repository, document its architecture or current state, or run `make about`.
metadata:
  opencode/autoinvoke: false
---

# Repository About Doc

Maintain `About.md` — the single human-facing "explain this repository" document at the repo root. It describes this LLM-maintained research wiki's architecture, directory layout, content coverage, conventions, tooling, and current state.

The document is **generated prose, not a changelog**. Every regeneration reads the live repository, verifies every number and claim, and rewrites only what is now wrong.

## When to use

- The user asks to update, refresh, regenerate, or extend `About.md`.
- The repo has changed materially: new wiki pages, new `raw/` sources, new skills, new tooling, or a changed convention.
- Someone runs `make about`.

## Non-negotiable invariants

1. **Path and title are fixed.** Save to `About.md` at the repository root. The H1 is exactly `# About This Repository`.
2. **No frontmatter, no table of contents, no badges, no images, no emoji.** This is plain Markdown.
3. **Six H2 sections, in this order:** `Core Architecture`, `Directory Map`, `Content Domains`, `Wiki Article Conventions`, `Tooling & Automation`, `Current State`.
4. **Separate major sections with a lone `---` line.** One after the intro paragraph block, then between each pair of H2 sections. Do not end the file with one.
5. **Prose paragraphs are single long lines.** Do not hard-wrap at a column width.
6. **Every number must be true at generation time.** Approximate counts use a leading `~` and a parenthetical breakdown, e.g. `~12 source files (8 Markdown, 4 PDFs)`.
7. **Be honest about gaps.** Missing `raw/`, empty `wiki/`, absent `outputs/`, no git history, and conflicting conventions must be stated plainly. Credibility comes from naming what is *not* done.
8. **Do not invent.** If a fact cannot be verified by reading the repo or running a command, omit it or mark it as unknown. Never carry over a stale claim just because it is already in the file.
9. **Conventions come from `UNIVERSAL.md` and the installed skills.** If `UNIVERSAL.md` conflicts with an implemented skill, report the conflict in `Current State`; use the convention the skills actually implement (`wiki/index.md`, `outputs/`, canonical frontmatter) unless the user has explicitly chosen otherwise.
10. **Length scales with the repo.** Aim for 60–140 lines while the project is a scaffold; expand toward 150–200 only when there are enough verified facts. Never pad to hit a target.

Read `references/format-spec.md` before writing, and `references/fact-collection.md` before running anything for numbers.

## Workflow

1. **Load the references.** Read both files in `references/`.
2. **Gather facts.** Run the commands in `references/fact-collection.md` from the repository root. Record the raw output; do not estimate from memory or from an existing `About.md`. For missing paths, record "absent" rather than treating the command as a failure.
3. **Read the current state.** Read `UNIVERSAL.md`, `README.md`, `makefile`, the installed skill IDs under `.opencode/skills/`, and the current `About.md` if it exists. Treat the existing document as a layout to preserve and a list of claims to re-verify — not as a source of truth.
4. **Reconcile.** For each section, decide: keep, update, add, or remove. Content that no longer exists must be deleted, not softened. New directories, skills, sources, or tooling must be added where a reader would look for them.
5. **Write the file** to `About.md` using the template in `references/format-spec.md`. Keep the voice and emphasis conventions described there.
6. **Validate** against this checklist:
   - [ ] H1 is exactly `# About This Repository`
   - [ ] Six H2 sections appear in the required order, spelled exactly as listed
   - [ ] Every table has a header row and a `|---|---|` separator row
   - [ ] Every count, size, and state claim is traceable to a command run this session
   - [ ] File paths in tables use backticks; key terms use `**bold**` on first use
   - [ ] The closing paragraph begins `In short:`
   - [ ] No frontmatter, emoji, TOC, or images
   - [ ] Missing directories are reported as absent, not described as empty unless verified empty
   - [ ] No section contradicts another (e.g. article counts match between Directory Map and Current State)
7. **Report** which sections changed and which claims were found stale.

## Updating vs. regenerating

- Prefer targeted edits for small drift (a count, a date, one new skill). Use the `edit` tool.
- Regenerate wholesale when two or more sections are materially wrong, or when the user asks for a refresh.
- Never restructure the six sections without being asked. If the user wants a new section, add it after the most closely related existing one and note the change.
- Never edit files under `raw/`, and do not "fix" wiki content as a side effect of updating `About.md`.
- Do not apply unrelated convention migrations while documenting; report them as current-state drift.

## Automation

`make about` runs this skill through OpenCode:

```make
about:
	opencode run --model $(MODEL) "@repo-about Update About.md from the current repository state."
```

The older `make explain` target prints a generic explanation and is not the supported path for maintaining `About.md`.
