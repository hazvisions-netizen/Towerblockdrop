# V0.5 · Progression and shared rules

Haz · 2026-12-30 · Gameplay baseline [f0910ea](https://github.com/hazvisions-netizen/Towerblockdrop/tree/f0910ea3d56d1237faba5f0cbdf8279101093f9d) · Team Create place 133893526452208, version 39

DA-045 cross-tests the V0.5 progression milestone (DA-038 to DA-044) on the current build. Haz's checks are solo Studio Play with one client driven through the Signal remote plus DevMode bots. Ben's two-client and simulated-phone evidence is cited from [V0.7](../v0.7/testing.md). No real multiplayer or physical device coverage is claimed.

## Features in V0.5

- Server-authoritative progression: XP, level, wins, rounds, best surviving floors, streaks (DA-038, `ServerScriptService/Progression`).
- Round modes: Standard 150 credits / 8 floors, Tight Budget 100 / 8, High Rise 200 / 12, enforced by Tower on the server (DA-039).
- One authoritative award per real participant per round (DA-041, `Rounds`).
- Progression and results UI, earned cosmetic, first-session hints (DA-042 to DA-044, Ben).
- Material rebalance (DA-040, `docs/BALANCE.md`).

## Differences from V0.4

V0.4 had no progression and one fixed budget and floor limit. Rewards are now earned per round and modes rotate.

## Acceptance

| Item | Verdict | Evidence |
| --- | --- | --- |
| Shared rules across clients | Pass (Ben, Studio two clients) | V0.7 testing: two clients, Standard, Tight and High Rise, all objects seen on both |
| Rule rotation | Pass (code and observation) | `RoundRules.pick`: odd rounds Standard, even rounds alternate Tight and High Rise; unforced rounds 14 Tight and 20 High Rise matched |
| Correct payouts | Pass (Haz, solo plus bots) | XP = 10 + 2 per survivor + 10 for a win: +24 for 2 survivors and a win, +26 for 3 and a win, +10 for zero survivors |
| Records and streaks | Pass (Haz) | wins 0 to 3, streak 0 to 3, best 0 to 3 over the run; streak resets on a loss |
| Ties | Pass (Haz, bots) | three identical towers share rank 1; with zero survivors nobody wins and XP is +10 |
| Valid stack restore | Pass (Haz) | Tight rejects the third Steel (88 of 100); a 3-Steel Standard tower is trimmed to 2 in the next Tight round and the trimmed tower persists |
| Simulated phone review | Pass for progression and collection (Ben, V0.7); menu and results on phones unverified | V0.7 iPhone simulation 401x778 and 750x381 |
| Linked review pack | This folder and its index row | |
| Documented gaps | Below | |

## Known issues and gaps

- Session wins on rows (DA-077) also count idle rounds, like `DropWins`, while progression only rewards rounds the player acted in. Intended, documented in `docs/ARCHITECTURE.md`.
- No physical phone coverage (DA-060 blocked on developers).
- No live DataStore test from a published server.
- Tie payouts with two real human clients not run.

## Open task IDs

DA-060, DA-064, DA-065 (closed multiplayer playtest), DA-078 and DA-083 (Ben, now unblocked by DA-077).

## Source paths

`src/ServerScriptService/Progression.luau`, `Rounds.server.luau`, `Scoring.luau`, `DevMode.luau`, `src/ReplicatedStorage/FirstDrop/RoundRules.luau`, `Tower.luau`, `Materials.luau`, `docs/PROGRESSION.md`, `docs/BALANCE.md`.

## Captures

No new V0.5 screenshots; the checks are numeric and recorded in [testing.md](testing.md). Ben's V0.7 captures cover the progression UI. A two-client capture set needs the DA-065 playtest.
