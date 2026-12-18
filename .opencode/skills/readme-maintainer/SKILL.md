---
name: README Maintainer
description: Update and maintain the root README.md so it accurately documents this LLM-maintained research wiki's purpose, instructions, commands, and worked examples. Use when asked to refresh, rewrite, extend, or verify README.md, add usage examples, or keep its command list in sync with the makefile and skills.
metadata:
  opencode/autoinvoke: false
---

# README Maintainer

Maintain `README.md` — the short, human-facing entry point at the repository root. It defines what the project is, points readers to the canonical instructions and convenience commands, and shows practical examples of how to work with the wiki.

The README is **documentation, not a changelog or a duplicate of `UNIVERSAL.md`**. It summarizes and links; deep conventions belong in `UNIVERSAL.md`, installed skills, and the `makefile`.

## When to use

- The user asks to update, refresh, extend, or verify `README.md`.
- The user wants to add or correct usage examples.
- A `makefile` target, model default, skill, or directory convention changed and the README may be stale.
- A new skill is installed and should be mentioned in the commands section.

## Non-negotiable invariants

1. **Path and title are fixed.** Save to `README.md` at the repository root. The H1 is exactly `# Wiki-LLM` unless the user explicitly asks to rename it.
2. **No frontmatter, no table of contents, no badges, no images, no emoji.** Keep it plain, concise Markdown.
3. **Core sections, in this order:** intro paragraph, `## Instructions and commands`, `### AI workflows`, `## Examples`.
4. **Commands must be real.** Every documented `make` target must exist in the current `makefile`, and every command shown must be runnable as written.
5. **Examples must be honest.** Show commands that fit the actual workflow: source documents go in `raw/`, generated pages in `wiki/`, reports in `outputs/`. Never imply `raw/` should be edited.
6. **Do not invent configuration.** Verify model defaults, target names, and skill invocations against `makefile` and `.opencode/skills/` before documenting them.
7. **Prefer targeted edits.** Keep the existing voice and structure; change only what drift requires. Regenerate whole sections only when materially wrong.
8. **No side effects.** Do not modify `raw/`, wiki content, the `makefile`, or installed skills while updating the README. Report drift instead.
9. **Examples use fenced `bash` blocks** with a short explanatory sentence before each block. Keep them copy-pasteable.

## Workflow

1. **Read the current state.** Read `README.md`, `UNIVERSAL.md`, and `makefile`. List installed skill IDs under `.opencode/skills/`.
2. **Verify the claims.**
   - Check that every documented target exists in the `makefile`.
   - Check that `MODEL` and `DATA` defaults match the current `makefile` if mentioned.
   - Check that directory names (`raw/`, `wiki/`, `outputs/`, `docs/`) match `UNIVERSAL.md`.
   - Check that any skill invocation named in examples corresponds to an installed skill.
3. **Decide changes.** For each line or section: keep, update, add, or remove. Remove commands that no longer exist; add new targets or examples where a reader would look for them.
4. **Propose before writing when the user is reviewing.** If the user asks to see the proposal first, present the full proposed diff/content and wait for acceptance. Apply only after approval.
5. **Edit the file.** Use targeted edits for small drift. Preserve the established section order and tone.
6. **Validate** against this checklist:
   - [ ] H1 is unchanged (`# Wiki-LLM`) and intro still names `raw/`, `wiki/`, `outputs/`
   - [ ] `## Instructions and commands` links to `UNIVERSAL.md` and `makefile`
   - [ ] `### AI workflows` lists only targets that exist in the `makefile`
   - [ ] `## Examples` contains fenced `bash` blocks with copy-pasteable commands
   - [ ] No example edits or deletes files in `raw/`
   - [ ] Model overrides and data-location overrides match the `makefile` variables
   - [ ] No invented paths, targets, or skills
   - [ ] No frontmatter, emoji, TOC, badges, or images
7. **Report** which sections changed and which claims were stale or verified.

## Example coverage

When extending the `## Examples` section, prefer these scenarios in this order:

| Example | Shows |
|---------|-------|
| First-time setup | `make init` |
| Add and ingest source material | copying into `raw/`, then `make update` |
| Ask a question | `make ask "…"` |
| Run maintenance tasks | `make about`, `make lint` |
| Run the full workflow | `make setup` |
| Use a different model | `make update MODEL=…` |
| Specify a data location | `make <target> DATA=…` when the target actually uses `DATA` |

Add other examples only when they reflect a real, commonly used workflow.

## Guardrails

- Never modify files in `raw/`, and never write an example that does so.
- Do not convert the README into an architecture document; that is `About.md`'s role via `@repo-about`.
- Do not duplicate the full article-format spec from `UNIVERSAL.md`; link to it instead.
- If conventions conflict, follow the current `makefile` and installed skills, and report the conflict.
- Show the proposal and wait for approval whenever the user indicates a review step.
