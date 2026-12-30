# Shared register

GitHub main is authoritative. Place lock for Drop Anything! (133893526452208) is **held by Haz** for DA-018, path ReplicatedStorage/FirstDrop/HUD (src/ReplicatedStorage/FirstDrop/HUD.luau), since 2026-12-30.

| ID | Milestone | Title | Description | Priority | Owner | Status | Dependencies | Acceptance | Systems | Branch | Evidence | Updated |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| DA-001 | Setup | Shared workspace | Bootstrap coordination and archive the existing prototype without editing Studio | P0 | Ben | NEEDS_TESTING | None | Shared instructions, backlog and verified source snapshot on GitHub | Repository and docs | main (initial bootstrap) | 12 sources matched Studio, schema and ignore checks passed. See TESTING.md | 2026-12-30 |
| DA-002 | V0.1 | Build controls | Check tap stacking, undo, reset and reuse | P0 | Ben | NEEDS_TESTING | None | One tap adds one aligned layer, undo refunds, reset clears, next round restores final design | Tower, HUD, Rounds | ben/DA-002-build-controls | f6dc999 solo UI, alignment, refund, reuse and rapid cap checks passed. Independent test pending. | 2026-12-30 |
| DA-003 | V0.1 | Server limits | Challenge invalid construction requests | P0 | Ben | COMPLETE | None | Reject ninth layer, >150 credits, malformed, stale, post-ready and cross-player edits | Rounds, Tower, Materials | ben/DA-003-server-limits | Solo invalid requests 4cdb4b5 and two-client target and Ready checks 3dd9d1c passed. | 2026-12-30 |
| DA-004 | V0.1 | Round timing | Exercise the eight phases with solo and early ready | P0 | Ben | NEEDS_TESTING | None | 15/3/3/6/4 s targets, early ready advances, reset repeats without errors | Rounds, DropClient | ben/DA-004-round-timing | Solo traces and valid early Ready in DA-004 report. Empty-server waiting, precise impact and multiplayer timing open. | 2026-12-30 |
| DA-005 | V0.1 | Fair drops | Compare six plots and three payloads | P0 | Haz | CLAIMED | None | Two clients see one shared object per player, same relative height and start, visible contact for each type | Objects, Rounds, Effects | haz/DA-005-fair-drops | Ball and anvil seen solo, sofa visual and sync open | 2026-12-30 |
| DA-006 | V0.1 | Material response | Replay five materials against all payloads | P0 | Haz | COMPLETE | None | Order changes outcome, brittle brick and rubber differ, identical inputs repeat exactly | Materials, Damage, Objects | haz/DA-006-material-response | Edit-mode module run (Haz): order changes outcome in 15 of 18 groups, brick vs rubber differ in 11 of 12 supported stacks (single floors of both are destroyed), identical inputs repeat 36 of 36, 45 payload x material x height runs valid. See TESTING.md | 2026-12-30 |
| DA-007 | V0.1 | Supported scoring | Check collapse and ties | P0 | Haz | COMPLETE_UNTESTED | None | Unsupported layers excluded, zero earns nothing, height then HP then lower cost, exact ties share wins | Damage, Scoring, Rounds | haz/DA-007-supported-scoring | Module run (Haz): detached floors excluded, zero survivors get no award (1 and 2 rows), height then HP then lower cost, exact tie gives both rank 1 and shared win. Unverified: live two-client tie | 2026-12-30 |
| DA-008 | V0.1 | Debris cleanup | Measure fragments and reset totals over repeated impacts | P1 | Haz | COMPLETE_UNTESTED | None | Cracks and breaks visible, chips clear after lifetime, no stale stacks or payloads across resets | Effects, Parts | haz/DA-008-debris-cleanup | Solo playtest, 3 rounds (Haz): 4-8 chips appear at DROP+2 and clear by DROP+3, DropShow 0 at RESET and 69 at each new build, no growth. Unverified: six bays, visual crack review | 2026-12-30 |
| DA-009 | V0.1 | Plot isolation | Exercise concurrent build and player lifecycle | P0 | Haz | COMPLETE_UNTESTED | None | Distinct plots, edits isolated, late join waits, departure frees slot, six active maximum | Rounds, Plots, Signal | none (no code change) | 2-client run: distinct plots 3/4, edits isolated, departure frees row. Unverified: live late join, six max (code-reviewed only), follow-up DA-015. See TESTING.md | 2026-12-30 |
| DA-010 | V0.1 | Camera recovery | Test own view, overview and navigation | P1 | Haz | IN_PROGRESS | DA-009 | Watch while eliminated, handle departure and respawn, next build returns home | View, DropClient | haz/DA-010-camera-recovery | Solo Arena and Next passed | 2026-12-30 |
| DA-011 | V0.1 | Mobile layout | Check touch interface at phone sizes | P1 | Ben | COMPLETE | None | Both orientations show costs, time, tower, object, results and reachable actions without overlap | HUD, View | ben/DA-011-mobile-layout | Independent visual review approved, both simulated orientations passed, 6f8b425 integrated b10ceee. Physical devices tracked DA-021. | 2026-12-30 |
| DA-012 | V0.1 | Results and rewards | Verify placement and session trophies | P1 | Haz | IN_PROGRESS | DA-007, DA-009 | Correct ranks and winners on both clients, one award per winner, no persistence or client awards | HUD, Scoring, Rounds | haz/DA-012-results-rewards | Solo win counter 1 then 2 | 2026-12-30 |
| DA-013 | V0.1 | Arena baseline | Compare restored arena and six sightlines | P1 | Haz | COMPLETE_UNTESTED | None | Six numbered pads, cranes and markings match, neighboring drops visible from overview | BuildYard, Plots, Parts | haz/DA-013-arena-baseline | Edit-mode check of existing yard (Haz): 576 descendants, 6 pads, BAY 01-06 labels, 12 crane posts, 6 markings, overview raycasts to all 6 plots clear. Unverified: restored arena (DA-020) | 2026-12-30 |
| DA-014 | V0.1 | Shared milestone reviews | Document the workflow and archive retrospective evidence | P1 | Ben | COMPLETE | None | Index, agent rule, captions and test evidence verified on GitHub | AGENTS.md, reviews/ | ben/DA-014-milestone-reviews | Integrated 8eed661. Ben confirmed independent ChatGPT review of GitHub screenshots, testing notes and 29 s clip passed. Workflow only. | 2026-12-30 |
| DA-015 | V0.1 | Plot lifecycle load | Live-test DA-009 gaps (from DA-009) | P1 | Unclaimed | UNCLAIMED | DA-009 | Late join mid-round waits for next round, rejoin keeps a clean slot, 3-6 clients get distinct plots, 7+ queue rotates fairly | Rounds, Plots | — | Code-reviewed in DA-009 only | 2026-12-30 |
| DA-016 | V0.1.1 | Locked builder and target checks | From DA-003, test with a second client | P0 | Ben | COMPLETE | DA-009 | No edits after Ready while another builds, no foreign stack changes | Signal, Rounds | ben/DA-016-two-client | 3dd9d1c two clients passed targeted edits and Ready lock. | 2026-12-30 |
| DA-017 | V0.1.1 | Timing edge checks | From DA-004, trace waiting, all-ready and first contact | P1 | Ben | NEEDS_TESTING | DA-009 | Empty server waits, all players ready advances once, first contact measured across clients | Rounds, Effects | ben/DA-016-two-client | Joint session 3dd9d1c both clients advanced once, impact 1.200/1.230 s. Empty waiting phase not observed directly. | 2026-12-30 |
| DA-018 | V0.1.1 | Zero-survivor placement | From DA-012, reproduce wipeout results | P1 | Haz | IN_PROGRESS | DA-007 | No winning placement or award for zero survivors | HUD, results | haz/DA-018-zero-survivor | Solo #1 visible alongside NO SURVIVORS | 2026-12-30 |
| DA-019 | V0.1 | Milestone review pack | Assemble the V0.1 review pack per reviews/README.md | P1 | Unclaimed | UNCLAIMED | DA-002, DA-003, DA-004, DA-005, DA-006, DA-007, DA-008, DA-009, DA-010, DA-011, DA-012, DA-013, DA-015, DA-016, DA-017, DA-018 | Versioned pack linked in the reviews index and verified on GitHub, solo vs multiplayer coverage stated honestly | reviews/ | — | Required by AGENTS.md, not started | 2026-12-30 |
| DA-020 | V0.1 | Source restore | Restore all src files into a disposable blank baseplate per ARCHITECTURE.md | P1 | Unclaimed | UNCLAIMED | None | Restored place runs a full round without errors, 576 yard descendants, six bays | All src, studio/BuildYard | — | Restore never independently tested | 2026-12-30 |
| DA-021 | V0.1 | Real device pass | Play on a physical phone in portrait and landscape | P1 | Unclaimed | UNCLAIMED | DA-011 | Build, ready, watch and results usable by touch on a real device, results recorded separately from simulator | HUD, View | — | Simulator only so far | 2026-12-30 |
| DA-022 | V0.1 | Spawn spacing | Check spawn seats for six players | P2 | Haz | COMPLETE | None | No two of six players spawn overlapping. Seat uses UserId%11 so collisions are possible | Rounds | haz/DA-022-spawn-spacing | Haz: Studio ids -1 to -6 seat at X 20,16,12,8,4,0 (no overlap). Real ids: 81% chance two of six share a seat (UserId mod 11). Fix raised as DA-032 | 2026-12-30 |
| DA-023 | V0.1 | Six-player baseline | Measure network and server cost with six clients | P2 | Unclaimed | UNCLAIMED | DA-009 | Record Signal bandwidth per tap and round, server memory and frame time, no sustained spikes | Rounds, Signal | — | Full state is broadcast on every edit, unmeasured | 2026-12-30 |
| DA-024 | V0.1 | Drift check | Compare Studio scripts with GitHub main before close | P1 | Unclaimed | UNCLAIMED | DA-019 | All 12 sources match main or differences are committed | All src | — | Last matched at DA-001 | 2026-12-30 |
| DA-025 | V0.2 | Audio | Impact, countdown, results and music | P1 | Ben | CLAIMED | DA-024 | Material-specific impact sounds, countdown ticks, results sting, music with volume control, client playback | Effects, HUD, new audio | ben/DA-028-impact-prototype | No sound in V0.1 | 2026-12-30 |
| DA-026 | V0.2 | Onboarding hints | First-round guidance for new players | P1 | Unclaimed | UNCLAIMED | DA-024 | New player sees tap to build, Ready and material hints once, dismissible, readable on phone | HUD | — | Not started | 2026-12-30 |
| DA-027 | V0.2 | New payload and material | Add one payload and one material within the deterministic damage model | P1 | Unclaimed | UNCLAIMED | DA-024 | Repeatable outcomes, balanced cost, visible contact, scoring unchanged | Objects, Materials, Damage, Effects | — | Not started | 2026-12-30 |
| DA-028 | V0.2 | Lighting and VFX pass | Polish yard lighting, impact and debris effects | P2 | Ben | IN_PROGRESS | DA-024 | Follows DESIGN_SYSTEM.md, clear impact sightlines, bounded debris, no mobile frame drop | Lighting, Effects | ben/DA-028-impact-prototype | Isolated presentation group with DA-025. DA-024 gates integration. | 2026-12-30 |
| DA-029 | V0.2 | Arena props | Model replacement yard props in Blender | P2 | Unclaimed | UNCLAIMED | DA-024 | Props match the palette, keep sightlines and stay within a mobile triangle budget | DropYard | — | Blender & Environment specialist | 2026-12-30 |
| DA-030 | V0.2 | Analytics funnel | Track round start, ready, finish and drop-off | P2 | Unclaimed | UNCLAIMED | DA-024 | AnalyticsService funnel events visible in the Creator Dashboard, no personal data | Rounds | — | Not started | 2026-12-30 |
| DA-031 | V0.2 | Persistent wins decision | Decide whether wins persist or show on a leaderboard | P3 | Unclaimed | UNCLAIMED | None | Decision recorded in DECISIONS.md. Implementation, if any, becomes a new task | Rounds, DECISIONS | — | Would supersede "Temporary wins only" | 2026-12-30 |
| DA-032 | V0.1 | Spawn seat fix | Seat players by slot instead of UserId mod 11 (from DA-022) | P2 | Unclaimed | UNCLAIMED | DA-022 | Six real players never share a spawn seat | Rounds | â€” | Defect found in DA-022. Rounds edit needs the place lock | 2026-12-30 |

V0.1 already exists in Studio. These are acceptance and gap checks, not instructions to rebuild it. Prior observations are developer evidence only. See [test log](TESTING.md). P0 is core play, P1 is supporting acceptance. Dependencies must be satisfied for integration. Claim isolated work autonomously per AGENTS.md. Record scope and open gates here, respect file ownership and locks, and move on after recording conflicts.

Valid owners are Unclaimed, Ben and Haz. Valid statuses are UNCLAIMED, CLAIMED, IN_PROGRESS, BLOCKED, NEEDS_TESTING, IN_TESTING, NEEDS_FIXES, TESTED, COMPLETE_UNTESTED and COMPLETE. COMPLETE_UNTESTED means judged over 80% likely to work with the unverified checks listed in its evidence. It satisfies dependencies. BLOCKED and NEEDS_FIXES rows start Evidence with `Blocked: <reason>. Next: <action and who>.` Follow [development](DEVELOPMENT.md) and [testing](TESTING.md) for transitions. Keep closed rows for history and never reuse IDs.

## Coordination notes

**Current policy · 2026-12-30** — GitHub coordinates routine work directly. No mutual approval for isolated prototypes. Existing acceptance rules remain. Historical requests below do not gate isolated work.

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

- 2026-12-30 · DA-011 Ben released 133893526452208 after saving unpublished version 5. HUD source is on ben/DA-011-mobile-layout pending reviewed integration. Preserve that change when syncing. DA-002 f6dc999, DA-003 4cdb4b5, DA-004 aa87ecf reports integrated.

- 2026-12-30 · DA-011 integrated after independent review. Ben claims DA-016 and DA-017 as one test group for a single two-client session covering DA-003 and DA-004. Haz retains DA-005 through DA-008. Ben requests Haz’s explicit agreement here before any pre-DA-024 prototype. Proposed scope is a disposable branch only, client camera, reduced motion, compact results, volume and DA-025 audio plus DA-028 impact visuals. Ben proposes owning audio and one bounded Lighting & VFX assignment. No shared Studio edits, integration, physics, scoring or timing changes. Please confirm scope and coordinate Effects with DA-008, DA-007 with DA-012/018 and any later timing work separately. DA-027, extra content and persistence deferred. No approval assumed.

- 2026-12-30 · Ben locked 133893526452208 for DA-016/017 StudioTestService probes only. No production source edits, no publishing or saved test scripts.

- 2026-12-30 · DA-016/017 joint run integrated 82e0075. Ben released 133893526452208, probes removed. DA-003 unblocked and passed. New instructions supersede the mutual approval request for isolated work.

- 2026-12-30 · Ben claims DA-028 and DA-025 as one isolated V0.2 presentation group on ben/DA-028-impact-prototype. Only new client presentation files, local camera and HUD, audio and review artifacts. No edits to Haz’s Effects, Parts, Rounds, Damage, Materials, Scoring or shared Studio. DA-024 remains an integration gate. No audio music or content expansion.
- 2026-12-30 Â· Haz took the place lock for DA-018 (HUD zero-survivor rank line, HUD.luau only).
