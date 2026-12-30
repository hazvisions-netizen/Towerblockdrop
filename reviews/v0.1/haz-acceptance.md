# V0.1 acceptance supplement (Haz)

**Haz, 30 December 2026 (DA-019).** Gameplay commit [58aa833](https://github.com/hazvisions-netizen/Towerblockdrop/commit/58aa8337748c2758927515a221625b42cd6c3730) on main, including the DA-018, DA-032, DA-033 and DA-034 fixes. Ben's [retrospective](README.md) and [evidence](testing.md) are unchanged. Detailed steps are in [docs/TESTING.md](../../docs/TESTING.md).

Environment: Roblox Studio, place 133893526452208, driven by Haz's agent over Studio MCP. **Coverage key:**
- **Solo:** one Play client.
- **Bots:** solo plus DevMode bots (DA-033) filling other plots server-side.
- **2-client:** Studio Server & Clients with two players.
- **Module:** Edit-mode require of the game modules.

No physical device was used.

| Task | Verdict | Coverage | Key evidence |
| --- | --- | --- | --- |
| DA-002 Build controls | Pass | Solo | +1 layer per tap, credits match HUD, Undo refunds 50, Reset clears, 0.000 stud alignment, design reused next round |
| DA-003 Server limits | Pass (Ben) | 2-client | See [V0.1.1 two-client supplement](../v0.1.1/ben-two-client.md) |
| DA-004 Round timing | Pass | Solo | 15.02 / 3.03 / 3.05 / 5.02 / 1.02 / 4.03 s against 15/3/3/5/1/4. Early Ready advances |
| DA-005 Fair drops | Pass, 2nd client unverified | Bots | Ball, sofa and anvil: 6 payloads for 6 rows, the same 15 stud start above every tower, contact at 1.18-1.20 s on all plots |
| DA-006 Material response | Pass | Module | Order changes outcome in 15 of 18 groups, brick vs rubber differ in 11 of 12 supported stacks, 36 of 36 repeats identical |
| DA-007 Supported scoring | Pass, live tie unverified | Module | Detached floors excluded, zero survivors not awarded, height then HP then cost, exact ties share |
| DA-008 Debris cleanup | Pass, six bays visual unverified | Solo | Chips clear within about 1 s, DropShow 0 at reset, no growth over 3 rounds |
| DA-009 Plot isolation | Pass | 2-client | Distinct plots 3 and 4, edits isolated, departure frees the row |
| DA-010 Camera recovery | Pass, forced respawn unverified | Solo | Watch while eliminated, PREV, ARENA and NEXT shown, next build returns home |
| DA-011 Mobile layout | Pass (Ben) | Emulation | See [V0.1.1](../v0.1.1/README.md). Real phone is DA-021 |
| DA-012 Results and rewards | Pass, two-client ranks unverified | Solo + review | One award per winner, session-only DropWins, no client writes |
| DA-013 Arena baseline | Pass | Edit + restore | 576 descendants, BAY 01-06, 12 crane posts, clear overview raycasts, restored copy identical (DA-020) |
| DA-015 Plot lifecycle | Pass, real rejoin unverified | Bots | 8 queued gives 6 rows, the late entry waits, the 7+ queue rotates, a clean slot after bots leave |
| DA-016 Locked builder | Pass (Ben) | 2-client | Ben 3dd9d1c |
| DA-017 Timing edges | Pass, empty WAITING by code only | Solo + bots | OBJECT_REVEAL once per round, unready player holds BUILDING despite auto-ready bots |
| DA-018 Zero-survivor placement | Fixed | Solo | NO SURVIVORS shows "0 floors, 0 HP" with no #1 |

Supporting work: DA-020 restored the snapshot into a blank place and played a round. DA-022 and DA-032 fixed spawn seat collisions. DA-023 and DA-034 capped build broadcasts at about 20/s. DA-024's drift pre-check found 13 of 13 sources matching Studio.

## Captures

| Overview | Six-bay results |
| --- | --- |
| ![The yard from the overview camera: six bays, cranes and markings](screenshots/haz-01-yard-overview.jpg)<br>The yard from the overview camera (25,50,105): six numbered bays, cranes and markings, with sightlines clear. | ![Six occupied bays after a sofa round, Bot3 wins](screenshots/haz-02-six-bay-results.jpg)<br>Six occupied bays after a sofa round (five DevMode bots plus the player). Bot3 wins. The player's row shows "#5, 2 floors, 135 HP". |

An impact capture was taken but not committed, because its header shows the developer's account name.

## Unverified

- A real second client for DA-005 visuals, DA-007 live ties, DA-012 ranks and DA-015 rejoin. Run Studio Server & Clients with two or more players.
- Six real clients and live-server memory (DA-023, DA-034).
- Physical phone in portrait and landscape (DA-021, blocked).
- Empty-server WAITING observed live (DA-017).
