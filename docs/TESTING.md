# Testing and evidence

## 2026-12-30 · DA-037 (Ben)

[Combined candidate 315e45c](../reviews/v0.4/testing.md) passed two-client anvil, spectator, four forced payloads, cleanup and simulated phone layout checks in a disposable restore. DA-036 still needs hardware.

## 2026-12-30 · DA-035 with DA-025/028 (Ben)

[Full test evidence](../reviews/v0.3/testing.md) at d2e6d8a. Two local clients agreed on anvil contact, 0 vs 2 floors and winner. Eliminated player watched the winner. Four normal-speed rounds with bots covered the three objects, reduced motion, reset and simulated phone layouts. Physical phone checks pending. Disposable place only.

The developer runs targeted checks, records actual results and moves implemented work to NEEDS_TESTING. Prefer Ben testing Haz and Haz testing Ben. The tester records their name, date, task, commit, Studio mode, devices and client count when setting IN_TESTING. Keep ownership unchanged. Record steps, expected vs observed, evidence and remaining gaps. Use NEEDS_FIXES for defects, retest fixes via NEEDS_TESTING, then TESTED only after passing required checks. COMPLETE requires acceptance and reviewed integration on main.

## Targeted checks

- Solo Play. Stack eight wood floors, reject a ninth. Reset, spend 150 on three steel floors, reject extra spend. Undo, refill, ready and verify locked edits fail. Observe repeated phases and restored design.
- Compare identical stacks and objects, swap rubber positions and try brittle brick. Verify detached floors score zero, ties use HP then cost and exact ties share awards. Check no award for total collapse.
- Studio Server & Clients. Use two clients with different designs. Check independent budgets, same payload and drop time, equal relative height, matching results and spectator views. Test late join, disconnect, respawn and return to building. Check six plots separately.
- Inspect DropShow after repeated rounds with the same design. Count descendants at matching phases and confirm chips expire and stacks reset. Test phone portrait and landscape. Separate simulator results from physical device results.
- Setup. On a fresh checkout confirm the ignored local identity and sample secrets stay untracked, verify the register schema and source paths, then test a disposable restoration per ARCHITECTURE.md.

## 2026-12-30 · Existing V0.1 developer observations

Single Studio client, iPhone 13 landscape simulation. [Construction](../Construction.jpg), [impact](../Impact.jpg), [results](../Results.jpg). The eight-floor design survived two identical anvil drops with one floor and 65 HP each time. Wins rose from one to two. Both subsequent builds had one stack and 135 descendants. Arena and Next switched views. Limits, undo/reset and ready were exercised via remote requests. Module checks covered material order, zero survivors, HP, cost and shared ties. These are historical developer checks, not independent acceptance.

The Studio multiplayer session, real devices, portrait layout, six-player load and full restoration remain unverified.

## 2026-12-30 · DA-001 developer checks

Ben's agent compared all 12 Luau sources against Studio Edit mode in place 133893526452208. Source text matched with file-end whitespace normalized. Verified Signal is a RemoteEvent and DropYard has 576 descendants. The builder comes from the original construction commands. No place edits or reconstruction test. Local checks passed for 13 register rows and dependencies, Markdown links, four TOML role files and Git exclusions. Independent review pending.

## 2026-12-30 · DA-009 developer checks (Haz)

Commit 6b27d34, Studio Server & Clients, 2 clients (ids -1, -2), driven via Studio MCP. Round 2 BUILDING: client -1 sent Reset, Wood, Wood; client -2 sent Reset, Steel. Both clients received rows -1 plot 3 Wood,Wood and -2 plot 4 Steel, so plots are distinct and each edit reached only the sender's stack. Kicked client -2 mid-BUILDING: server players 1, rows -1:3 only, phase continued. Rounds code review: rows built only at round start (late joiners queue), at most 6 rows, rotation when the queue exceeds 6, edits matched by sender UserId. No defects found, no code change.

Open: live late join during a round, rejoin, 3-6 clients and the 7+ queue rotation. Needs independent cross-test.

## 2026-12-30 Â· Haz batch: DA-006, DA-007, DA-008, DA-013, DA-022

Studio place 133893526452208 via MCP, no place edits. Haiku subagents wrote the test scripts; Haz's lead agent ran and reviewed them.

- DA-006 (Edit, Damage module): 45 single-material runs valid across 3 payloads x 3 heights. Order permutations changed the outcome in 15 of 18 groups. Brick vs rubber in supported stacks differed in 11 of 12 (e.g. bowling ball on X,Steel,Steel: brick 3 alive and 143 HP, rubber 0). A single floor of either is destroyed by every payload, so they tie at 0. Identical inputs repeated 36 of 36.
- DA-007 (Edit, Damage + Scoring): a partial collapse with 1 of 4 floors alive counts only connected floors and ranks below a taller survivor. One and two zero-survivor rows give no winners. Height beats HP, HP beats cost, lower cost wins at equal height and HP, and an exact tie gives both rank 1 and shared winners. Live tie not run.
- DA-008 (solo Play, client): 3 consecutive rounds with design Brick,Brick,Wood,Wood and payloads sofa, sofa, anvil. DropShow 81 at reveal, 4 to 8 chips at DROP+2, 0 by DROP+3, 0 at RESET, 69 at each next build. No stale stacks or growth.
- DA-013 (Edit): DropYard has 576 descendants, 6 pads, labels BAY 01-06, 12 crane posts and 6 markings. Raycasts from the overview camera (25,50,105) to each plot are clear. Restored arena not compared (DA-020).
- DA-022: Studio test ids -1 to -6 seat at X 20,16,12,8,4,0, no overlap. Real UserIds: about 81% chance two of six share a seat. Raised DA-032.
## 2026-12-30 - Haz batch: DA-010, DA-012, DA-018

Solo Play in place 133893526452208 via MCP. Haiku subagents wrote the review and test scripts; Haz's lead agent ran them.

- DA-018: cause was HUD.luau line 101 printing the rank for every row. Scoring correctly gives tied zero-survivor rows rank 1 and leaves winners empty. Fix shows the rank only when alive is above 0. Edited in Studio under the place lock and exported to src (bytes match apart from the trailing newline). Solo wipeout (one Wood floor) now shows NO SURVIVORS and "0 floors, 0 HP" with no #1.
- DA-010: the camera stayed Scriptable on own plot 3 through build, drop and results while eliminated. The watch bar showed PREV, ARENA and NEXT, and the next build returned home. A forced server respawn was not achieved: the client set an attribute, and client attributes do not replicate.
- DA-012: code review PASS for rank order, shared ties, winners string, one award per winner, session-only DropWins and no client writes. Repo grep found no DataStore. Two-client ranks not run.
## 2026-12-30 - DA-033 developer testing mode (Haz)

Solo Play, place 133893526452208, via MCP Server context. Added 5 bots (Steel,Steel,Wood / Brick x4 / Rubber,Concrete,Wood / Wood x9 / Steel x3). Tower rules trimmed Wood x9 to 8 and Steel to 3 under the 150 budget. With speed 5 and object 3, one round took 6.7 s through all eight phases. Six rows got plots 3,4,2,5,1,6, the anvil was used, and Bot5 (Steel x3, 2 floors alive) won with rank 1. Bots never award DropWins, and the real player's count stayed 0. skip moved BUILDING to OBJECT_REVEAL within 0.3 s, an unknown command returned the help text, and the console had no errors. Studio and src bytes match (trailing newline aside). The live-server guard is RunService:IsStudio(), checked by code review only.
## 2026-12-30 - Haz batch: DA-015, DA-023, DA-032 (DevMode bots)

Solo Play via MCP with DevMode bots; bots replace extra clients for queue and plot logic only.
- DA-032: after the seat fix, the real player spawned at X -20 (seat 1) and again after LoadCharacter.
- DA-015: speed 6, 7 bots plus 1 player. Round A had 6 rows with plots 3,4,2,5,1,6. A late bot added during A's BUILDING was not in A. Round B held all 2 excluded entries plus the late bot, with distinct plots. After clearbots, round C had only the player. 7 of 7 checks passed.
- DA-023: 5 bots with 5-8 floor towers plus the player, speed 3. Server state JSON max 1167 B, avg 841 B, 6 rows. Client got 21 events in 32 s, totalling 16.2 KB, max 1191 B. 6 taps gave 6 broadcasts. Client frame avg 16.7 ms, max 28 ms. No console errors. Studio memory (about 2.1 GB) is the whole Studio process and is not a server baseline. Heartbeat stat read 0 in Studio. Worst-case bandwidth estimate raised as DA-034.
## 2026-12-30 - DA-034 sync bandwidth (Haz)

Rounds now sets dirty=true on an accepted edit instead of calling sync(). The phase loop flushes once per 0.05 s tick, so broadcasts are capped at about 20 per second across all players, however many tap. Solo Play: 12 Wood taps 0.05 s apart gave 8 broadcasts in 1.23 s, the own stack ended at 8 floors (limit), the 4 over-limit taps were rejected, and there were no console errors. Studio and src match. Six simultaneous real clients not run.
## 2026-12-30 - DA-020 source restore and V0.2 prototypes (Haz)

Shared place saved (Team Create version 9) and closed. A blank local tmp/restore/blank.rbxlx was opened and given a Baseplate and SpawnLocation.
- DA-020: all 13 files under src/ on GitHub main were fetched and created (11 ModuleScripts, 1 Script, 1 LocalScript, FirstDrop Folder, Signal RemoteEvent) with 0 errors. studio/BuildYard.luau returned 564 top-level children: DropYard has 576 descendants, BAY 01-06, 12 crane posts. Play with 3 DevMode bots at speed 5 ran BUILDING through RESET and back to BUILDING. Bot1 won, the client had HUD and DropShow, and the console had no errors.
- Prototype branches loaded into the same disposable place (Hints, DropClient, Funnel, Rounds, Materials, Objects, HUD, Effects) with object 4 and 2 bots at speed 2. The SAFE payload dropped (4-part model). A Bamboo,Bamboo,Bamboo,Brick,Concrete,Steel bot won with 3 floors and 181 HP. The build bar had 6 tiles (Bamboo at 1/6). The first hint read "Tap a material to add a floor", was gone after Ready, and was not shown in the next round. Funnel hooks raised no errors (Studio does not send analytics). Console clean.
- DA-029: Blender 5.2 headless built a traffic cone (144 tris, 2.0x2.0x2.38 studs), crate stack (108, 7.5x6.0x6.5) and jersey barrier (36, 10x2.25x2.5) as FBX plus a blend. Not imported.
- The disposable file was saved to tmp only. The shared place was reopened: Rounds matches main with DA-034, DevMode is present, there is no Funnel or Hints, and the yard has 576 descendants.

## 2026-12-30 - Haz cross-tests: DA-002, DA-004, DA-017 (Ben) and DA-005

Shared place on main code, solo Play via MCP.
- DA-002 (client): after Reset and a 0.25 s pause, Wood, Brick and Steel each added +1 and the stack read Wood,Brick,Steel. HUD credits went 150, 140, 120, 70 as expected. Undo gave Wood,Brick and refunded 50. Reset cleared. Concrete,Wood then Ready advanced to OBJECT_REVEAL early, and the next round restored Concrete,Wood. Own Stack model held Wood, Brick and Steel floor Models with 0.000 stud X/Z offset. A first tap sent under 45 ms after Reset was dropped by the per-player rate limit, which is intended.
- DA-004 and DA-017 (server, DevMode state polled every 0.02 s): speed 1 round 2 gave BUILDING 15.02, OBJECT_REVEAL 3.03, COUNTDOWN 3.05, DROP 5.02, RESOLUTION 1.02, RESULTS 4.03 s. At speed 3 with 2 auto-ready bots and an unready player, round 3 gave 5.03, 1.02, 1.03, 1.72, 0.37, 1.38 s (targets/3). OBJECT_REVEAL was entered once per round. No console errors.
- DA-005 (server + client, 5 bots with 1-4 floors plus the player): bowling ball and sofa rounds each had 6 payloads for 6 rows, start 15.01 studs above each tower top and contact at 1.18 s. The anvil round had 6 for 6, start 15.02 and contact 1.20 s on every plot. A first pass showed -2.00 and 0.05 s for the player's empty row (no tower top); the rerun built one floor.
## 2026-12-30 - V0.2 integration of DA-026, DA-027 and DA-030 (Haz)

After DA-024 closed, the three prototype branches merged cleanly into main (6f532db). All 15 src files were synced into the shared place (Effects, HUD, Hints, Materials, Objects, Funnel, Rounds and DropClient changed) and hash-verified 15 of 15. One round at speed 2 with object 4 and 2 bots: SAFE dropped (4-part model), the Bamboo tile was present, Bot1 won, and the console was clean. Hints had already shown in round 1 before the bots joined, so they were correctly not repeated. The place was saved as Team Create version 10.

## 2026-12-30 - Haz V0.5/V0.6 batch: DA-039, DA-040, DA-046, DA-058 (main bdd291b, Team Create v12)

Before integration, all 19 sources matched main f321256 and the place was saved as v11 for backup. Merging DA-040, DA-039 and DA-046 changed Hints, Materials, RoundRules (new), Tower, DevMode and Rounds, and Studio then matched 20 of 20.
- DA-039 server test, solo with 1 bot at speed 10: rotation 1 standard, 2 tight, 3 standard, 4 highrise. The Tight edit cap stopped at 2 Steel, the default at 3 Steel, High Rise at 12 Wood. Forced modes gave standard n3 cost 132, tight n2 cost 88 cut 1, highrise n2 cost 88. state.rules was present at BUILDING, object nil until reveal, client received highrise 200/12. PASS, no console errors.
- DA-040 harness: see docs/BALANCE.md (before and after matrices, 3 modes x 4 payloads, plus the 2 prototype payloads).
- DA-046: BuildPlayground returned 104 parts. CHECK PASS: 0 safety-box overlaps, 42 rays (6 overview to drop point, 30 overview to columns 0-24 studs, 6 build cameras) with 0 Playground hits. DropYard 693 descendants.
- DA-058: see the task row. The Studio process memory rose 19 MB over 4 rounds while instance counts stayed flat; Studio memory includes editor and client and is not a server baseline.
## 2026-12-30 - Haz V0.5-V0.8 prototypes and cross-tests

- Isolated test place (retired after use): the 23 src files from 5cd35ff (the DA-041, 053, 059, 063 stack) were restored with 0 errors, plus BuildYard. With 2 bots at speed 6, client-side private profiles showed one award per round (lastXP 10, the formula for 0 survivors without a win), rounds +1 each and no win. Sync spam gave 5 replies for 40 requests in 2 s. The console was clean apart from the unknown asset 203785492.
- Pure tests in Edit mode (module source wrapped in the test, nothing added to the place): Purchases PASS 12, Challenges PASS 11. On day 17 the set was mats3, rounds3, win1.
- DA-059 abuse test on Team Create v12 (main code): all malformed remotes were rejected, 200 rapid taps gave 1 accepted Steel, the round reached RESULTS, the stack stayed within 8 floors and 150 credits, and Sync answered 100 of 100 (fixed on branch). Remaining P2s from the audit: an empty round still cycles all phases, respawn re-seats in every phase, the Progression busy-wait has no timeout, and design trimming is permanent (intended).
- DA-025 and DA-028 cross-test details are in their task rows.
## 2026-12-30 - V0.5 server integration (Haz, main 093146f, Team Create v13)

Under the place lock, 22 of 22 sources matched main 1b84d3f before the change (no unsaved Team Create edits). The merge added Challenges and Purchases and changed Rounds, Funnel and Tower; 24 of 24 sources then matched. Solo Play with 1 bot at speed 5, 12 rounds: rounds where the player acted (Reset, Wood, Brick, Ready) awarded +10 XP each (0 survivors). The idle round 3 awarded nothing (XP stayed 20). After rounds3 completed, Claim:rounds3 gave +15 XP, a repeat claim +0, claimed=true. Final level 2. Console had no errors (the unknown asset 203785492 warning is excluded).