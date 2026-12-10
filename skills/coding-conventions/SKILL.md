---
name: coding-conventions
description: Use when writing, reviewing, planning, or designing code; when the user corrects or steers a code style/structure/test choice worth remembering; or when starting code work in a repo that has no project catalog.
---

# Coding Conventions

A living, per-scope catalog of how code should be written, plus the mechanics for capturing and applying it. The skill ships the **engine**; conventions live in writable files so they survive plugin updates:

- **Personal / cross-project** → `$CLAUDE_PLUGIN_DATA/conventions/<language>[-<framework>].md` — how you write code anywhere; use the `-<framework>` form only when the rule needs that framework's primitives. The session-start context carries the resolved absolute path; if it has no `Personal catalog (...)` line, the personal catalog is unavailable this session — offer project scope only and say why.
- **Project** → `<git root>/.claude/conventions/<area>.md` — how THIS repo does things (checked in), one file per concern (e.g. `testing.md`, `services.md`, `errors.md`); reuse an existing area file that fits before creating one. Plain data only: **never write a project `SKILL.md`** — a checked-in mechanics copy would drift from the plugin.
- **Shipped examples** (read-only) → `$CLAUDE_PLUGIN_ROOT/skills/coding-conventions/conventions/` — format reference, not content.

Discover by listing the `conventions/` dirs (personal + project); read only the file matching what you're working on. The project catalog is that of the git root of the files being worked on (`git -C <path> rev-parse --show-toplevel`), which may differ from the session's start directory; fall back to `$CLAUDE_PROJECT_DIR`. This applies before writing a design spec, an implementation plan or any subagent brief, not only code; briefs name the catalog files by absolute path.

## Conventions only help when they're in context
The one thing that makes or breaks this skill: a convention is followed only if it's loaded when the code is planned or written.
- **Before planning, designing, or writing code in an area, read the applicable `conventions/*.md` and conform** — plans included (propose tests/code in the recorded shapes, not generic ones).
- **Verify before presenting.** Writing drifts to default shapes *even when you know the convention* (e.g. generic `should {}` blocks instead of the project's `runTest` helper). So after drafting a plan or any code that includes tests/code, re-read the matching `conventions/*.md` and rewrite any step that doesn't conform. **Keep it cheap:** relevant area file(s) only, code/test steps only, once; open exemplar *source* only if drift is flagged.
- When **delegating** code or planning to a subagent, name the relevant `conventions/*.md` in its brief — the `CLAUDE.md` block only points at the catalog; naming the file makes it actually read it.

## Scope: global vs project
**Global** if the sentence still makes sense in another repo (only language/framework primitives); **project** if it names repo-specific types/modules/architecture. Test: *"would this make sense elsewhere?"*
- **Precedence:** when both bear on the code, **project wins**; global fills the gaps. A personal entry and a project entry that disagree are neither a duplicate nor a conflict — leave both; never edit the personal catalog because one repo differs.
- **A rule can be both** (not a duplicate): the portable principle lives in global; its concrete, enforceable instantiation lives in project (`File.kt#symbol @sha`) and ends with a link `↔ global: <personal file>.md#<pattern heading>` (the personal file's actual name). Never merge or flag the two against each other. Omit the link when only the project half is saved and add it when the global half is recorded later; when recording a global half that a project entry already cites, reuse the cited file and heading exactly. Global entries never carry an example (a `path#symbol` only resolves in its own repo) — for a concrete exemplar, record a "both" rule.

## Entry format & staleness (point, don't paste)
Each entry is a `## <short pattern name>` section with **Rule** (one line) · **Why** (one line) · **Example →** `path/File.ext#symbol @a1b2c3d` (project entries only). Never paste code — the repo is the source of truth.
- The path is a **live pointer** (tracks HEAD); the SHA is an **anchor, not a pin** (`git rev-parse --short HEAD` when last confirmed). If the exemplar file is uncommitted or modified at save time, omit `@sha`; `/refresh` adds it.
- **Point at the latest, most-evolved instance** of a pattern — the shape you'd want copied, not an early iteration the code outgrew (use `git log` recency as a signal).
- **Staleness check before applying:** path missing at HEAD → recover the shape with `git show <sha>:<path>` (if that fails or there is no anchor, work from the rule text) and propose a repoint at the next checkpoint. Otherwise `git diff --quiet <sha> HEAD -- <path>`: exit 0 → trust it; anything else (dirty, unknown sha) or no anchor → re-read and follow the rule as the code now shows it. Don't edit the entry mid-task — note it as its own item for the next batched checkpoint or `/refresh`. Never scan the whole repo — check per-entry, only when about to use an entry.

## Capturing a convention
Two sources, two tempos:
- **User corrects/steers a choice, or says "remember this" — eager.** Highest signal: apply the change, then at the **end of that turn** make a **simple one-item offer** — *record as <global | project | both>? · reshape · skip* (not the multi-item review below). Never defer to a checkpoint that may not come.
- **You notice a reusable pattern while writing/reviewing/adopting code — batched.** Collect silently; present **once, together, at the next checkpoint** (commit gate, end of edit/review) — don't drip one prompt per pattern. (When adopting an existing pattern as a template, imitate and record its *latest* instance.)

**Dedup first — either tempo (eager or batched):** before offering, read every personal `<language>*.md` for the language in play and **every** project `<area>.md` (they're small) plus the prose docs (`CLAUDE.md`/`AGENTS.md`/style guide), then classify each candidate — **already captured** (say so, offer nothing) / **New** / **already in prose** (offer only an upgrade: a `conventions/<area>.md` entry that cites the prose source plus pointer+anchor; never edit the prose doc) / **refines existing** (merge, don't duplicate; merging into a personal entry rewords the body only — never rename its heading, other repos cite it) / **conflicts** (flag; user resolves; never store both). Classify each half of a "both" candidate separately: a global half already in the personal catalog leaves the project half New, offered with `↔ global:` pointing at the existing entry.
<!-- ponytail: dedup is the model reading a scoped file, no index. Fine while files stay small; split by concern if one grows huge. -->

**Present as one batched review:** a numbered list (each: rule · why · clickable `path:line` · proposed scope). Fold a "both" candidate into a single item (project instantiation + global principle, default save both). Then one decision — **Save all · Pick a subset · Skip all** — looping on reshape/scope-flip until saved or skipped. On save, write to the right location and anchor per *Entry format*. Catalog saves are never swept into a feature commit: at a commit gate, offer them as a separate approval-gated commit (`git add` by explicit path — the catalog files and the `CLAUDE.md` holding the block); if declined, say they remain in the working tree. Any file that was already dirty before the save stays out of the commit — say so.

**Bar for entry:** capture a reusable *rule/structure/approach*, not a one-off edit (changing one field = instance → skip; "prefer an enum for an evolving set" = pattern → capture). Skip what's already captured, trivial, or lint-enforced. Being visible in the codebase is **not** a reason to skip — a pointer records *where* the exemplar is, which is the value.

## Bootstrapping a repo
No `.claude/conventions/` yet? Don't ask up front. The first offer to record a project-scoped rule says it also starts `.claude/conventions/` and adds the pointer block below to `CLAUDE.md`; create both only on that approved save (or via `/seed` for a deliberate up-front harvest). On every approved project-scoped save, re-ensure the block; if it is missing or its text differs, list "insert/update CLAUDE.md pointer block" as a visible item in the offer. Insert into the file that already holds the markers, else the repo-root `CLAUDE.md`, else `.claude/CLAUDE.md` if that is the only one present, else a new minimal root `CLAUDE.md` — never both; idempotent between the markers:
```
<!-- coding-conventions:start -->
Coding conventions for this repo live in `.claude/conventions/`. Before planning or writing code, read the relevant `<area>.md` and follow it; project conventions override personal/global. After drafting a plan or code that includes tests/code, re-check each step against the relevant `<area>.md` and fix any drift before presenting (writing drifts to default shapes even when the convention is known). When the user corrects or steers a code style/structure/test choice (or asks to remember one), offer to record it (project `.claude/conventions/` or your personal catalog) at the end of the turn.
<!-- coding-conventions:end -->
```

## Commands (deliberate, opt-in — never automatic)
- **`/seed`** — one-time harvest to populate a fresh catalog.
- **`/refresh`** — maintain the catalog: re-anchor, repoint, merge, drop. Reviews conventions, not code.
- **`/align`** — bring code into line with the catalog: find violations, propose fixes, apply across similar files (it *changes code*). Diff-scoped (`--all` for full); runs `/refresh` first; remembers skips in `.align-skips.md`; on a clean tree commits one-per-convention.
