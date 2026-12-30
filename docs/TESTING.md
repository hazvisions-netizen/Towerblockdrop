# Testing and evidence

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
