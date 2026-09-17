---
description: Maintain the coding-conventions catalog itself — refresh drifted exemplars, repoint rotted ones, merge dups, drop dead entries. Reviews the conventions, never your code.
---

Maintain the **convention catalog itself**. Use the **coding-conventions** skill's mechanics; do not reinvent them.

Drift-check (steps 1–2) the project catalog `$CLAUDE_PROJECT_DIR/.claude/conventions/` (ignore `.align-skips.md`); the personal catalog `$CLAUDE_PLUGIN_DATA/conventions/` has no pointers, so hygiene (step 3) only. For each entry:

1. **Drift check (objective)** — the skill's staleness check (a missing or unknown sha counts as dirty).
   - Clean → leave it.
   - Dirty but the exemplar still demonstrates the rule → just **bump the anchor**; if the rule's shape has genuinely changed, propose a wording update too.
   - Path gone at HEAD → recover the old shape with `git show <sha>:<path>`, then **repoint** to a fresh live exemplar + new anchor; if no live instance exists, propose **drop**.
2. **Better exemplar exists?** — even when the current pointer hasn't drifted, a newer, more-evolved instance of the pattern may now exist elsewhere (the early `RepoFilter` you pointed at, vs. the refined one it grew into). If so, **repoint** to the latest/most-evolved instance + fresh anchor. Use git recency as a signal; keep this light — don't exhaustively scan, just check obvious siblings of the current exemplar.
3. **Hygiene** — within one catalog, flag near-duplicate entries to **merge**, obsolete/dead entries to **drop**, and vague wording to **tighten**. Keep entries terse (rule · why · pointer). Never rename or remove a personal-catalog heading — other repos cite it via `↔ global:`; reword the body, and for merge or drop keep the heading with a one-line body (`See #<heading>` / `Retired.`).

**Linked global principles:** when this run re-anchors or reshapes a project instantiation whose shape changed enough that its `↔ global:` target now reads wrong, propose a wording update to that global entry too. If the target is absent (it lives in another user's personal catalog), leave the link untouched. (Whether a global principle is still best practice is out of scope.)

If `.claude/conventions/` exists, also check `CLAUDE.md` (root or `.claude/`) still has the skill's managed pointer block with current text; if not, add "insert/update CLAUDE.md pointer block" to the batch.

Present everything as **one batched review** (numbered list; each line = the entry and the proposed change: re-anchor / repoint / merge / drop / reword). Then a single decision: **Save all · Pick a subset · Skip all** (subset = reply with numbers to drop or reshape).

**Commit:** **one commit for the whole run**, `git add` by explicit path, covering only the project-catalog files this run modified plus the `CLAUDE.md` holding the block if it was updated; files already dirty before the run stay out — offer that pending change as its own commit first (never `.align-skips.md`; personal-catalog edits are saved to disk and listed in the summary, not committed), e.g. `Refresh conventions: re-anchor 3, repoint 1, merge 1, drop 1`. Always approval-gated (show the diff summary + proposed message; approve / edit message / skip) — never auto-commit. Keep this commit separate from any code changes.
