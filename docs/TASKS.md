# Shared register

GitHub main is authoritative. Place lock for Drop Anything! (133893526452208) and its shared exports is **Ben · DA-011 · 2026-12-30 · ReplicatedStorage/FirstDrop/HUD only**.

| ID | Milestone | Title | Description | Priority | Owner | Status | Dependencies | Acceptance | Systems | Branch | Evidence | Updated |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| DA-001 | Setup | Shared workspace | Bootstrap coordination and archive the existing prototype without editing Studio | P0 | Ben | NEEDS_TESTING | None | Shared instructions, backlog and verified source snapshot on GitHub | Repository and docs | main (initial bootstrap) | 12 sources matched Studio, schema and ignore checks passed. See TESTING.md | 2026-12-30 |
| DA-002 | V0.1 | Build controls | Check tap stacking, undo, reset and reuse | P0 | Ben | NEEDS_TESTING | None | One tap adds one aligned layer, undo refunds, reset clears, next round restores final design | Tower, HUD, Rounds | ben/DA-002-build-controls | f6dc999 solo UI, alignment, refund, reuse and rapid cap checks passed. Independent test pending. | 2026-12-30 |
| DA-003 | V0.1 | Server limits | Challenge invalid construction requests | P0 | Ben | BLOCKED | None | Reject ninth layer, >150 credits, malformed, stale, post-ready and cross-player edits | Rounds, Tower, Materials | ben/DA-003-server-limits | Solo limit, malformed, stale and post-ready checks passed. Cross-target and waiting-ready checks need two clients. | 2026-12-30 |
| DA-004 | V0.1 | Round timing | Exercise the eight phases with solo and early ready | P0 | Ben | NEEDS_TESTING | None | 15/3/3/6/4 s targets, early ready advances, reset repeats without errors | Rounds, DropClient | ben/DA-004-round-timing | Solo traces and valid early Ready in DA-004 report. Empty-server waiting, precise impact and multiplayer timing open. | 2026-12-30 |
| DA-005 | V0.1 | Fair drops | Compare six plots and three payloads | P0 | Haz | CLAIMED | None | Two clients see one shared object per player, same relative height and start, visible contact for each type | Objects, Rounds, Effects | haz/DA-005-fair-drops | Ball and anvil seen solo, sofa visual and sync open | 2026-12-30 |
| DA-006 | V0.1 | Material response | Replay five materials against all payloads | P0 | Unclaimed | UNCLAIMED | None | Order changes outcome, brittle brick and rubber differ, identical inputs repeat exactly | Materials, Damage, Objects | — | Wood, steel and rubber order spot checks | 2026-12-30 |
| DA-007 | V0.1 | Supported scoring | Check collapse and ties | P0 | Unclaimed | UNCLAIMED | None | Unsupported layers excluded, zero earns nothing, height then HP then lower cost, exact ties share wins | Damage, Scoring, Rounds | — | Synthetic HP, cost, tie and zero checks, live ties open | 2026-12-30 |
| DA-008 | V0.1 | Debris cleanup | Measure fragments and reset totals over repeated impacts | P1 | Unclaimed | UNCLAIMED | None | Cracks and breaks visible, chips clear after lifetime, no stale stacks or payloads across resets | Effects, Parts | — | Solo repeated count 135, six bays open | 2026-12-30 |
| DA-009 | V0.1 | Plot isolation | Exercise concurrent build and player lifecycle | P0 | Haz | COMPLETE_UNTESTED | None | Distinct plots, edits isolated, late join waits, departure frees slot, six active maximum | Rounds, Plots, Signal | none (no code change) | 2-client run: distinct plots 3/4, edits isolated, departure frees row. Unverified: live late join, six max (code-reviewed only), follow-up DA-015. See TESTING.md | 2026-12-30 |
| DA-010 | V0.1 | Camera recovery | Test own view, overview and navigation | P1 | Unclaimed | UNCLAIMED | DA-009 | Watch while eliminated, handle departure and respawn, next build returns home | View, DropClient | — | Solo Arena and Next passed | 2026-12-30 |
| DA-011 | V0.1 | Mobile layout | Check touch interface at phone sizes | P1 | Ben | IN_PROGRESS | None | Both orientations show costs, time, tower, object, results and reachable actions without overlap | HUD, View | ben/DA-011-mobile-layout | iPhone 13 landscape simulation only | 2026-12-30 |
| DA-012 | V0.1 | Results and rewards | Verify placement and session trophies | P1 | Unclaimed | UNCLAIMED | DA-007, DA-009 | Correct ranks and winners on both clients, one award per winner, no persistence or client awards | HUD, Scoring, Rounds | — | Solo win counter 1 then 2 | 2026-12-30 |
| DA-013 | V0.1 | Arena baseline | Compare restored arena and six sightlines | P1 | Unclaimed | UNCLAIMED | None | Six numbered pads, cranes and markings match, neighboring drops visible from overview | BuildYard, Plots, Parts | — | Existing yard 576 descendants, restore untested | 2026-12-30 |
| DA-014 | V0.1 | Shared milestone reviews | Document the workflow and archive retrospective evidence | P1 | Ben | COMPLETE | None | Index, agent rule, captions and test evidence verified on GitHub | AGENTS.md, reviews/ | ben/DA-014-milestone-reviews | Integrated 8eed661. Ben confirmed independent ChatGPT review of GitHub screenshots, testing notes and 29 s clip passed. Workflow only. | 2026-12-30 |
| DA-015 | V0.1 | Plot lifecycle load | Live-test DA-009 gaps (from DA-009) | P1 | Unclaimed | UNCLAIMED | DA-009 | Late join mid-round waits for next round, rejoin keeps a clean slot, 3-6 clients get distinct plots, 7+ queue rotates fairly | Rounds, Plots | — | Code-reviewed in DA-009 only | 2026-12-30 |
| DA-016 | V0.1.1 | Locked builder and target checks | From DA-003, test with a second client | P0 | Unclaimed | UNCLAIMED | DA-009 | No edits after Ready while another builds, no foreign stack changes | Signal, Rounds | — | Solo only | 2026-12-30 |
| DA-017 | V0.1.1 | Timing edge checks | From DA-004, trace waiting, all-ready and first contact | P1 | Unclaimed | UNCLAIMED | DA-009 | Empty server waits, all players ready advances once, first contact measured across clients | Rounds, Effects | — | Solo traces only | 2026-12-30 |
| DA-018 | V0.1.1 | Zero-survivor placement | From DA-012, reproduce wipeout results | P1 | Unclaimed | UNCLAIMED | DA-007 | No winning placement or award for zero survivors | HUD, results | — | Solo #1 visible alongside NO SURVIVORS | 2026-12-30 |

V0.1 already exists in Studio. These are acceptance and gap checks, not instructions to rebuild it. Prior observations are developer evidence only. See [test log](TESTING.md). P0 is core play, P1 is supporting acceptance. Dependencies must be COMPLETE. Coordinate overlapping systems before claiming edits.

Valid owners are Unclaimed, Ben and Haz. Valid statuses are UNCLAIMED, CLAIMED, IN_PROGRESS, BLOCKED, NEEDS_TESTING, IN_TESTING, NEEDS_FIXES, TESTED, COMPLETE_UNTESTED and COMPLETE. COMPLETE_UNTESTED means judged over 80% likely to work with the unverified checks listed in its evidence. It satisfies dependencies. Follow [development](DEVELOPMENT.md) and [testing](TESTING.md) for transitions. Keep closed rows for history and never reuse IDs.

## Coordination notes

### 2026-12-30 · V0.1 allocation

**Haz’s proposed queue** — Haz’s AI must claim and verify each task on main before work begins. This list grants no ownership.

1. DA-009 — Plot isolation
2. DA-005 — Fair drops
3. DA-006 — Material response
4. DA-007 — Supported scoring
5. DA-008 — Debris cleanup

**Ben** retains DA-001 and DA-014. Finish DA-014, including independent review, before starting implementation on DA-002, DA-003, DA-004 or DA-011. Keep each new claim at CLAIMED until work starts.

**Unallocated** — DA-010, DA-012 and DA-013.

Normally keep one task IN_PROGRESS per developer. Run acceptance tests and limit fixes to reproduced defects. Coordinate edits to shared modules, especially Rounds and Materials, before changing them. Claim and verify the exclusive Studio place or file lock on main before editing.

Record dated releases, handovers, blockers and place locks here with the task ID, owner and affected path. Keep the current lock above in sync.

- 2026-12-30 · DA-014 independent review passed and workflow accepted. Gameplay acceptance remains open. Ben starts DA-002 solo checks only. DA-012 defect reported without claiming it. Destroy every floor in solo play and results show #1 alongside NO SURVIVORS. Expected no winning placement.

- 2026-12-30 · Ben DA-003 blocked pending coordinated two-client isolation test. DA-009 normal edits are supporting evidence only. No edits to Rounds or Signal.

- 2026-12-30 · Ben DA-004 solo timings recorded. DA-011 simulation begins. Scope restricted to HUD layout. No edits to shared round, scoring or plot logic.

- 2026-12-30 · DA-011 Ben locks place 133893526452208 for HUD-only source sync. Landscape results wrap the star and next-round timer. No .rbxl files involved. DA-016 to DA-018 record follow-up checks without assigning Haz.
