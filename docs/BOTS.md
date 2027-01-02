# Bots fill empty places (DA-169)

Asked for by Ben on 2 January 2027. Suggested owner: Haz. Rules voted 3 to 0 by Claude, ChatGPT and Gemini, see [DECISIONS](DECISIONS.md). This is server logic. No new art or screens are needed.

## What players get

Every round has six towers. If only two people are playing, four bots build next to them. When a real player joins, they take a bot's place from the next round.

## Rules

| Rule | Detail |
|---|---|
| Number | Bots fill up to six rows. Real players always go first. One setting for the target number, one to switch bots off |
| Real players needed | No round starts without a real player who pressed PLAY. If the last real player leaves, the round ends cleanly and the server goes back to waiting |
| Names | Friendly, and always start with BOT, for example `BOT Bolt`. Every screen that shows the row's name then marks it, with no screen edits. Also set `row.bot=true` for later use |
| Building | Floor by floor, spread over about the first 8 seconds, so it looks alive |
| Waiting | Bots never hold up a round. When every real player is ready, the bots finish at once |
| Fair play | Same mode, budget, prices and floor limit as players. No savings, no Shield, no boosts |
| No cheating | A bot picks its tower during building, before the object is chosen. It never reads `state.object`, a forced object or a chaos object |
| Strength | A mix of sensible, greedy and silly towers. Starting target: a sensible player alone against five bots wins about 4 in 10 rounds |
| Winning | A bot can win, and session wins may show on its row |
| Never for bots | XP, levels, challenges, saved data, leaderboard places, analytics steps or purchases |

## What the code does today

Checked in `src/ServerScriptService` at fb4c34a. Check again before you start.

- Bots exist only through `DevMode.luau`, which does nothing on live servers. Live bots need their own module, for example `Bots.luau`.
- `Rounds.server.luau` fills up to six rows from `queue`. Test bots are plain tables in that queue, with a finished tower and `ready=true` from the start. Real bots must start with an empty stack.
- Do not put live bots in `queue`. `while #queue==0` is what stops a round without real players, and the rotation for more than six players must only count real ones. Add bot rows after the real rows instead.
- `phase` keeps running while `#rows>0`. With bots in `rows`, that stays true after every real player has left. Check for real players instead. DevMode test bots can stay as they are.
- `phase` ends building early when every row is ready. That is where "bots finish at once" belongs.
- Build with `Tower.edit(row.stack,key,row)`, so limits and budget are checked the same way as for players. Set `dirty=true` after a change, so there is still at most one update per tick.
- DevMode bots use ids from -1001 down, and Studio test players also have negative ids. Use a separate range for live bots, and never decide "is this a bot" by a negative id.
- Clear a bot's entry in `wins` when it leaves, or keep fixed bot names and ids per server.
- Players who leave lose their row during the round. Do not add a bot halfway through; fill the place in the next round.

## Files

Yours: `Bots.luau` (new), `Rounds.server.luau`, and `DevMode.luau` if needed. Please leave MainMenu, HUD, StatCard, Standings and Hints alone: Ben's Codex works there for DA-167 and DA-168. DA-152 also touches `Rounds.server.luau`, so finish one before starting the other.

## Done when

1. One, two, five, six and seven real players give the right number of bots: 5, 4, 1, 0 and 0. State which of these were simulated.
2. A player joining mid-round takes a bot's place in the next round.
3. Everyone leaving mid-round returns the server to waiting, with no errors and no bots left behind.
4. A player who is ready early does not wait for bots.
5. All three modes keep bots within budget and floor limit.
6. At least 1,000 simulated rounds per mode, using the real damage code: win rate of a sensible player against five bots, and how often nobody survives. Put the numbers in `docs/BALANCE.md`.
7. Nothing is saved or awarded for a bot, and no analytics step is sent.
8. With bots switched off, the game behaves as it does now. DevMode `bot`, `clearbots` and `state` still work.
9. Long BOT names fit on name plates and results on an 844x390 landscape phone. If not, shorten the names.

Do not publish. Push the branch, record the results under DA-169, and say what still needs a live test.

## Not part of this

Bot characters on the crowd platform, chat messages from bots, and bots voting for a map (DA-120).
