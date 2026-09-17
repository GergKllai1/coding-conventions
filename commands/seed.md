---
description: Seed the coding-conventions catalog — one deliberate harvest pass over this repo, then the normal batched review.
---

Do a **one-time catalog harvest** for the current repo: scan the codebase now for the dominant conventions worth recording.

Invoke the **coding-conventions** skill and follow its mechanics exactly — do not reinvent them:

1. **Scan for patterns, not instances.** Look across the repo for recurring, reusable decisions: how tests are organized, how modules/services are wired, how errors are modeled, naming and layout conventions, the shape of external clients/services, etc. Pick patterns that recur — skip one-offs, anything trivially obvious, and anything already enforced by lint.
2. **Pick a canonical exemplar + anchor for each project-scoped candidate**, per the skill's entry format (the latest, most-evolved instance).
3. **Apply the scope test** per candidate; a seed of a specific repo is usually project-scoped, but split out any genuinely global principle.
4. **Dedup** per the skill's capture flow (catalog + prose docs, same classes).
5. **Present as one batched review** with a single `Save all · Pick a subset · Skip all` decision. Expect this batch to be larger than a normal checkpoint batch; that is the point of a deliberate seed.
6. On save, write project entries to `$CLAUDE_PROJECT_DIR/.claude/conventions/<area>.md` (create the directory/files if missing; no project `SKILL.md`), global ones to the personal catalog (saved to disk, not committed), and ensure the `CLAUDE.md` pointer block per the skill's bootstrap section.

**Commit:** offer one approval-gated commit, `git add` by explicit path — the `.claude/conventions/*.md` files this run created or modified and the `CLAUDE.md` holding the block if it was inserted/updated; files already dirty before the run stay out (say so) (e.g. `Seed coding conventions catalog`) — show the diff summary + proposed message; never auto-commit.
