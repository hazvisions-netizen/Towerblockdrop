# V0.5 testing · DA-045 progression cross-test

Tester: Haz (AI-driven Studio MCP). Environment: Roblox Studio, Team Create place 133893526452208 v39, solo Play, one client (the Haz client) driven through the `FirstDrop.Signal` remote, plus DevMode bots. Fresh session profile (Studio memory). `speed(2)`. Emulation only.

Each round: set the payload and bots, wait for a BUILDING round that includes the Haz client, send `Reset` then the material keys, then `Ready`; read the server rows at RESULTS and the client's private profile before and after (`Sync`).

| Test | Setup | Expected | Actual | Verdict |
| --- | --- | --- | --- | --- |
| Lost round | Wood, Brick vs Bamboo bot, Bowling Ball | both wiped, cheaper tower ranks first, no win, XP +10 | Haz alive 0 rank 2, bot rank 1, no winners; XP 0 to 10, rounds 1 | Pass |
| Tie | Wood, Brick vs two identical bots | shared rank 1 | all three rank 1; zero survivors so no winners; XP 10 to 20 | Pass |
| Wipeout | single Wood vs Anvil | alive 0, XP +10, streak 0 | alive 0, XP 20 to 30, streak 0 | Pass |
| Tight budget | Tight round, three Steel requested | only two accepted (88 of 100) | stack Steel, Steel | Pass |
| Win payout | Tight, two Steel survive | XP +10 +4 +10 = +24, wins +1, streak 1, best 2 | XP 30 to 54, wins 1, streak 1, best 2 | Pass |
| Win payout | Standard, three Steel survive | XP +26, wins 2, streak 2, best 3 | XP 54 to 80, wins 2, streak 2, best 3 | Pass |
| Stack restore | next rounds after a Tight round | 3-Steel tower trimmed from the top to 2 and kept | stack Steel, Steel in the following High Rise round; win +24, XP 104, level 2 | Pass |
| Rotation | unforced rounds | odd Standard, even alternate Tight and High Rise | round 14 Tight, round 20 High Rise | Pass |
| Console | whole run | no errors | no errors or warnings | Pass |

Harness note: forced modes from `rules()` apply to the next round to start, which in this run was an in-between round; the table records the mode each tested round actually had.

## Not proven by this run

- Two real human clients (see Ben's V0.7 two-client evidence) and real replication delay or disconnects.
- Physical phones, touch input and frame time.
- Live DataStore persistence on a published server.
