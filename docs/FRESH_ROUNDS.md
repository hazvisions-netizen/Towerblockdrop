# Fresh towers and saved credits (DA-157, DA-158)

Decided by Ben on 2027-01-01 after playtesting: **every round starts with an empty pad, and credits you did not spend roll over to your next round.** Each round becomes a real choice: spend big now, or save for the next one.

Today it works the other way round: the old tower comes back whole and unspent credits are lost.

## The rules

1. After the results, every tower is cleared. Everyone builds from nothing each round, winners too.
2. Credits for a round = the round's normal budget + what you saved.
3. What you have left when building ends becomes your savings for the next round.
4. **Starting value, for the balance pass to change:** you can bring at most **50** saved credits into a round. Claude, ChatGPT and Gemini voted 3 to 0 for this cap. Keep it as one number in one place.
5. You only save in a round where you built at least one floor. Doing nothing earns nothing, and your earlier savings stay.
6. Savings last for the visit and are not stored after you leave. New and late players start with 0.
7. Credits are never sold for Robux and never become a reward.
8. The floor limit of each mode stays the same.

Example: Standard gives 150. You spend 120, so 30 is saved. Next round you start with 150 + 30 = 180.

## On screen

- At the start of building, the saved coins fly into the credit counter: **150 + 30 SAVED**. Then the counter shows one number.
- While building, one small line shows what rolls over: **NEXT ROUND +30**. At the limit it shows **MAX**.
- The old tower leaves the pad with a short, fun clear-out between rounds. It must be finished before building starts.
- Use the components and words from [the design system](DESIGN_SYSTEM.md). Nothing covers the tower, the cards or READY.

## What to change in the code (as of main b6ca9ea)

- `Rounds.server.luau`: `design[p]` is the same table as `row.stack`, so the old tower returns by itself. Clear it only after RESULTS, because results, the One Move tip, challenges and rewards still read it. Give every row its own budget (additive field, for example `row.budget`, with `row.saved`). `state.rules.budget` stays the normal budget of the mode.
- `Tower.edit` already takes a budget: pass the row's own budget. `Tower.fit` and `row.trimmed` are no longer needed for players, since nothing is carried over to trim.
- `HUD.luau` works out credits left from `s.rules.budget`: use the row's budget. Check `Hints.luau` (credits total) and the tutorial text too.
- `OneMove.luau` must check against the player's own budget. Its card talks about a tower that is now gone, so say clearly that it was last round's tower.
- `DevMode` bots keep their given tower every round, otherwise tests with full towers break. Add a Studio command to set a player's savings.
- A failed round gives everyone their old savings back. The server alone decides all numbers.
- A Shield Floor mark never carries over to the next tower. An unused boost is not spent.

## DA-157 is done when

- Ten rounds in a row with a player and bots: always an empty pad, the right credits and the right savings, in all three modes.
- Tested: spend everything, save 1, save more than 50, do nothing, press READY early, run out of time, get wiped out, win, join late, leave and return, a failed round, a map change between rounds.
- The server refuses a tower that costs more than that player's own credits.
- Two players with different savings each see their own numbers.
- Fits a phone on its side (844 x 390), no new console errors, CheckYard OK.

## DA-158: the balance pass

Do this straight after DA-157, before changing any prices by feel.

- **Losing on purpose:** does a cheap Wood tower now and a rich round next beat playing normally? It should not, over a full map of four rounds.
- **Idea to test first (ChatGPT):** you only save in a round where you spent at least half of the round's normal budget. Today one Wood floor is enough to save the full 50.
- **The cap:** compare 0, 25, 50 and 75, for each mode. Earlier tests showed one build winning everything in High Rise at 240 credits, and 50 extra makes 250. High Rise probably needs a smaller cap or a smaller budget. See [BALANCE.md](BALANCE.md).
- **Falling behind:** someone who was wiped out must still be able to win the next round.
- **Time:** is 15 seconds enough to build from nothing, mainly 12 floors in High Rise on a phone? Time it with real taps, then decide on the length.
- **Equal results:** the cheaper tower wins a tie today. With savings it is rewarded twice. Keep or change it on purpose.
- **Material prices and the Shield Floor** still make sense when towers are built fresh every round.

Finish with before and after numbers in BALANCE.md, then a playtest by Ben and Haz.
