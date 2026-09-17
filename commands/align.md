---
description: Align your code to the coding-conventions catalog — find violations, propose fixes, apply across similar files. Diff-scoped by default; pass --all for a full-repo sweep.
---

Align your **code to the convention catalog** — find code that violates recorded conventions (no matter who wrote it) and bring it into line. Use the **coding-conventions** skill's mechanics.

**Scope:**
- Default: **diff-scoped** — `git diff --name-only HEAD` plus `git ls-files --others --exclude-standard`.
- `--all`: full-repo sweep. Don't read every file: shortlist per convention with `git grep` on the pattern's tell-tale tokens and read only files with a hit.

**Run order:**
1. **Run `/refresh` first** so you never enforce stale rules. Conventions whose exemplar path is still missing at HEAD after refresh are out of scope for this run — list them and move on.
2. Load the relevant conventions for the languages/areas in scope.
3. **Lean on existing lint.** If a convention is mechanically checkable and already covered by a linter, skip it — let lint handle it. Spend effort only on **structural/semantic** conventions a linter can't express.

**Finding & triage:**
4. Scan the in-scope files for violations. Report up front: **how many files have violations, against which conventions**, and let the user choose which to walk through (a subset, or all).
5. Walk each violation: show the offending `path:line`, the convention it breaks, and the **proposed fix**. Options per violation: **Approve · Shape (discuss/adjust) · Skip**. Skip also offers *skip all similar in scope* (same convention), writing one ledger line per path.
6. **Skip-memory:** record skips in `$CLAUDE_PROJECT_DIR/.claude/conventions/.align-skips.md`, one line per skip: `- <path> · <area>.md#<heading> · <blob-hash>` where the hash is `git hash-object <path>`. Write the ledger once at the end of the run, hashing each path after approved fixes are applied; replace an existing line for the same path · convention; drop lines whose path no longer exists or whose `<area>.md#<heading>` resolves in neither the project nor the personal catalog. On later runs, suppress a skipped violation **unless `git hash-object <path>` now differs**.
7. After an approved fix, **offer to apply the same fix to all similar files** in scope (same violation of the same convention), as one batch.

**Commit:** only when `git status --porcelain` was empty before the run, ignoring `.align-skips.md` (so in practice `--all` runs) — otherwise the in-scope files hold the user's own uncommitted work: leave the fixes in the working tree and say so. When committing: **one commit per convention**, `git add` by explicit path (the files that convention fixed), e.g. `Apply Either-return convention across 6 services`. Always approval-gated: show diff summary + proposed message, then approve / edit message / skip; offer to bundle the rest into one commit for anyone who doesn't want per-convention gates. Refresh commit(s) land first, then the per-convention code commits, with the ledger in the last one; if no code commit is made but the ledger changed, offer a ledger-only commit `Update align skip ledger`.
