# V0.6 testing · DA-051 combined visual review

Tester: Haz (AI-driven Studio MCP). Environment: Roblox Studio, Team Create place 133893526452208 v39, solo Play, one client plus DevMode bots. Emulation only; no hardware, no second human client.

## Combined payload pass

Steps: Play; menu and blur hidden; fixed camera `CFrame.lookAt((0,40,62),(0,26,-8))`; `DropDev` `speed(2)`, `rules("standard")`, `bot({"Wood","Bamboo","Brick","Wood"})` (bay 3), `bot({"Steel","Concrete","Rubber"})` (bay 4); for n = 1..6 `object(n)`, capture at COUNTDOWN and 1.25 s into DROP. Reset with `clearbots()`, `speed(1)`, `object(nil)`, `rules()`.

| Payload | Expected | Actual (server rows at DROP) | Verdict |
| --- | --- | --- | --- |
| 1 Bowling Ball | hangs on one cable, released, collapses the top floors | Wood x4 alive 1, Steel x3 alive 2; haz-01/02 | Pass |
| 2 Sofa | two-point sling, wide hit | alive 1 and 2; haz-03/04 | Pass |
| 3 Anvil | heavy, deep collapse | alive 0 and 1; haz-05/06 | Pass |
| 4 Safe | heavy, deep collapse | alive 0 and 1; haz-07/08 | Pass |
| 5 Mattress | two-point sling, soft | alive 3 and 2; haz-09/10 | Pass |
| 6 Kettlebell | hook through handle | alive 0 and 1; haz-11/12 | Pass |

No console errors during the pass.

## Supporting checks from the integrated tasks

| Check | Result | Source |
| --- | --- | --- |
| Hang clearance, High Rise 12 floors, all six payloads | 0.80 studs under the hook, 1.9 to 3.7 above the top floor; 15 on a 1-floor tower | DA-080 |
| Cables after release | 0 visible 0.6 s into DROP | DA-080 |
| Pads and hooks on plots | all 6 pads and 6 hooks 0.000 from plot centres after the DropYard offset fix | 2026-12-30 register note |
| Cranes centred | each bay removed 39 and built 39 crane parts; hook y +55.7 unchanged | DA-104 |
| Skyline and props | 279 parts added, 0 rejected by sightline and footprint rules, 66 placeholders removed | DA-079 |
| Material details | Rubber bumpers fixed after first pass hid them; Anvil drop on all six materials without errors | DA-081 |

## Unverified

- Real phone readability and frame time.
- Multiplayer spectating from another client.
- DA-103 trim realignment (Ben).
