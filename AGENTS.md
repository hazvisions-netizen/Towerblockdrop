# Drop Anything!

Original Roblox multiplayer game. V0.5 development uses the shared Team Create experience.

## Shared development for Ben and Haz

Ben and Haz may edit Drop Anything! (133893526452208, universe 10797496419) concurrently in Team Create. Verify the Studio target, Edit mode, connection, GitHub claim and exact owned script, module and asset paths. Coordinate shared interfaces on GitHub. Compare owned sources and editor buffers before editing. Preserve concurrent work and never edit another developer’s claimed paths. Sync only task changes, commit your Studio drafts for collaborators, verify owned source parity and test. Never publish without approval. Another developer working elsewhere is no blocker.

Reserve an exclusive lock only for full-place restoration or replacement, major architectural migration, destructive global changes, release or rollback. Record operation, owner, scope and date in TASKS on main, push and verify before starting, then explicitly release after handoff. Honor existing exceptional locks. Record migration approval in DECISIONS and TASKS first.

Use local places only for specific isolated tests. Bring tested changes back through reviewed GitHub and shared Studio integration, then retire the test copy. Keep backups separate. Do not maintain parallel development places. These rules supersede earlier disposable-place guidance.

## Required session workflow

Read and update GitHub directly. Autonomously claim available work and proceed without human relays or mutual approval. Dependencies gate integration. A separate prototype branch or disposable Studio place can proceed before dependencies close, within claimed file boundaries. Never edit another owner's files or bypass exceptional operation locks. If work conflicts, record BLOCKED with the reason and next action, then pick another safe task. Reserve human approval for destructive or irreversible changes, breaking shared interfaces, major architecture decisions and conflicts agents cannot resolve. Preserve acceptance, testing and reviewed integration requirements.

1. Read this file first. Read the ignored .developer.local in this checkout. Only Ben or Haz is valid. If missing or invalid, ask once and store the confirmed name locally. Never infer from a path, account or commit author. Never commit identity or credentials.
2. Check git status, fetch origin, read origin/main:docs/TASKS.md and sync clean main with git merge --ff-only origin/main. Preserve dirty work. Review active claims, locks, dependencies, docs/DEVELOPMENT.md, docs/DECISIONS.md and relevant architecture, design, roadmap and testing sections before implementing.
3. Follow docs/DEVELOPMENT.md for every claim. Push a register-only CLAIMED commit to main and verify it on GitHub before any task work. Use the conflict procedure above. No local-only claims, force pushes, work for the other owner or violating exceptional locks.
4. Work on the named task branch. Keep approved decisions and shared interfaces intact. Either developer may approve Rojo, an architecture migration or a milestone change; record it in docs/DECISIONS.md and a dated register note so the other is informed. Specialists inherit the parent developer and verified task, read their .agents role and never claim, transfer or integrate work independently.
5. Save source and Studio exports locally, run targeted checks, record actual results, limitations and next steps, update the register safely and push the task branch. Use reviewed integration. Only mark COMPLETE on main after acceptance, testing and integration. Leave enough evidence for a fresh session.
6. Record every task event in docs/TASKS.md on main as it happens: claiming, starting, creating a new task, needing testing, testing, needing fixes and completing. Update owner, status, branch, evidence and date, and add a dated coordination note for handovers, blockers and locks. Push and verify each update on GitHub. Never leave task state only in a branch, local file or chat.
7. Mark a task COMPLETE when its acceptance checks pass. If they cannot all be run but you judge it over 80% likely to be working, mark it COMPLETE_UNTESTED and list the unverified checks in its evidence. These rules take precedence over the stricter completion rules in step 5 and docs/DEVELOPMENT.md.
8. If a test or task reveals further work such as a defect, an untested gap or a follow-up, add it to docs/TASKS.md as a new Unclaimed task with the next DA number, its dependencies and the source task ID, in the same register update.
9. When setting BLOCKED or NEEDS_FIXES, start the task's Evidence with `Blocked waiting on <Ben|Haz|developers>: <what is missing>. When unblocked: <who does what>.` The first part says who must act now; the second says what happens after they do. Name the developer whose task, review or decision is needed, or `developers` for human actions such as phone tests, imports, publishing or approvals. Add a dated coordination note. At session start each AI must search the register for `waiting on <its developer>` and clear those first. When your work unblocks the other developer, say so in a coordination note. Clear the prefix when unblocked. The dashboard shows who each task waits on.
10. dashboard.html is the shared live tracker and reads docs/TASKS.md on main directly. Updating the register on main updates the tracker, so both AIs must push every task change to docs/TASKS.md as it happens, never batch it at the end. Keep the table format exact (13 columns, valid status names, DA IDs) so the tracker can parse it, and after each push open the tracker or re-read origin/main to confirm the change shows. Edit dashboard.html only to change the tracker itself.

## Milestone reviews

Ben, Haz and their agents must deliver a review pack at every completed development milestone. Follow [the shared review workflow](reviews/README.md), link the version in its index and verify the evidence on GitHub before closing the milestone. Preserve prior versions and each contributor's submissions. Never claim multiplayer or real-device coverage from solo simulation.

## Team

The lead owns architecture, integration, project state, testing and scope decisions. Handle straightforward work directly. Delegate only when specialist expertise is necessary. Never start the whole roster automatically.

Use only the specialist needed for the current scope.

- Physics & Gameplay uses `.codex/agents/physics_gameplay.toml`
- Blender & Environment uses `.codex/agents/blender_environment.toml`
- UI/UX uses `.codex/agents/ui_ux.toml`
- Lighting & VFX uses `.codex/agents/lighting_vfx.toml`

Give each specialist one narrow deliverable, exclusive edit boundaries and a clear acceptance check. Keep shared interfaces with the lead. Avoid duplicate implementation and repeated independent audits. Use the lowest suitable available model and reasoning effort. Reassess the configured defaults only when availability or task complexity warrants it.

## Skills

All AIs on this project must use the shared skills in `.agents/skills/` (see its README). Before Roblox work, load the skills that fit the task, for example `roblox-luau-architecture`, `roblox-debugging-bugfix`, `roblox-playtest-qa`, `roblox-ui-implementation` or `roblox-studio-workflow`. Load `.agents/skills/ponytail/SKILL.md` at session start and keep it at ultra level. If your tool does not auto-discover `.agents/skills`, read the SKILL.md files directly. Project rules here and in docs/ take precedence over any skill, and docs/TASKS.md stays the only tracker.

## Developer testing mode

Use DevMode (DA-033) to test fast instead of waiting for real rounds or extra clients. It exists only in Studio playtests; live servers ignore it. From the Server context (for example Studio MCP `execute_luau` with `datamodel_type="Server"`), call `game.ServerStorage.DropDev:Invoke(command, ...)`:

- `bot({"Steel","Wood"})` adds a bot with that tower. Bots take plots, auto-ready, score and win like players, but never get DropWins. Stacks follow the Tower limits; `bot(stack,"highrise")` builds under that mode's limits (12 floors). Bots get session `wins` on rows (DA-077). `clearbots()` removes them and their wins.
- `object(n)` forces payload n from Objects (1 bowling ball, 2 sofa, 3 anvil, 4 safe). `object(nil)` restores random.
- `speed(k)` runs phases k times faster from the next phase. `speed(1)` restores normal.
- `rules("tight")` forces the next round's mode (standard, tight, highrise). `rules()` restores rotation.
- `skip()` ends the current phase now. `state()` returns a copy of the round state, so call it again for fresh values.

World safety (DA-132): run `studio/CheckYard.luau` before and after every shared Studio edit and before saving or publishing; if it says MISSING, stop and follow docs/DEVELOPMENT.md "World safety".

Reset to `speed(1)`, `object(nil)` and `clearbots()` when finished. Bots do not replace real multi-client checks such as replication, camera or HUD on a second screen, so record which evidence used bots.

## Token efficiency

- Prefer cheap subagents. Hand narrow, well-defined work such as searches, file lookups, boilerplate, register checks and log reading to the lightest capable model, for example Claude Haiku or an equivalent small or mini Codex model, at low reasoning effort. Reserve larger models for architecture, integration and hard debugging.
- Brief each subagent fully so it does not need to explore. Ask for short, structured results, not narration.
- Use the ponytail skill at ultra level at all times: make the smallest change that fully solves the task and keep code and replies minimal.
- Use the ADHD skill to keep responses short and sweet: lead with the outcome, use bullets, skip filler. Where a tool has no such skill, follow this rule anyway.
- Do not re-read unchanged files, repeat searches or rerun checks without a relevant change.

Preserve approved systems unless explicitly instructed otherwise. Avoid speculative redesign and open-ended refinement. Run targeted tests against the changed behaviour and stop when acceptance criteria are met. Report completed work, blockers and known limitations concisely.
