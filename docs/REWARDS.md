# Daily and playtime rewards (V0.11)

Asked for by Ben on 1 January 2027. Ideas from Claude, ChatGPT and Gemini. Already in the game: daily spin (10 to 50 XP), three daily challenges, one free Shield Floor a day. They stay.

## Seven days

| Day | Reward | What it is |
|---|---|---|
| 1 | 50 XP and 1 Shield Floor | Useful straight away |
| 2 | Hazard Stripes | Black and yellow trim around your bay |
| 3 | Cardboard Tower | Your floors look like cardboard boxes. Strength unchanged |
| 4 | 2 Shield Floors | |
| 5 | PROFESSIONAL PANCAKE | Name title everyone can see |
| 6 | Panic! | Platform emote: jump up and grab your head |
| 7 | Golden Anvil Hat | A small golden anvil on your head. The big one, shown from day 1 |

- A missed day costs nothing. The calendar waits and carries on. (3 to 0)
- After day 7 a new week starts with a different big item. (3 to 0) Ideas: Sofa Hat, Whale Hat, Flattened Hard Hat.
- An item somebody already owns becomes 50 XP or 1 Shield Floor.
- One reward per UTC day, after the first finished round that day.

## Playtime

| Time | First time | Every day after that |
|---|---|---|
| 15 min | 30 XP | 30 XP |
| 30 min | 1 Shield Floor | 1 Shield Floor |
| 45 min | Flying Feathers: a trail behind the object falling on your tower | 30 XP |
| 1 hour | Confetti Cannon: a landing effect on your tower | 50 XP |
| 2 hours | Sofa Surfer: a win dance on a flying sofa | none |
| 3 hours | Golden Wrecking Ball: a win effect, a shiny ball circles your tower | none |

- The first time through, all play time adds up across days, so nobody needs three hours in one sitting. After that, the first four start again every day. ChatGPT preferred once for life, Gemini every day. This is the middle way.
- Only time in rounds counts, building or watching from the platform. The main menu and standing idle do not. (3 to 0)

## Rules

- The server counts time, decides and saves. A reward is given exactly once, also after leaving, rejoining or a failed save.
- Items change looks only, never strength, scores or prices. Shield Floors keep their normal limit of one boost per round.
- Effects never cover towers, buttons or the results.
- No countdowns, no lost streaks, nothing to buy, no pop-up during building or the drop. A small dot on the button shows that something is ready.

## Server (DA-152, Haz, 2 January 2027)

- `ServerScriptService.Rewards`, DataStore `DropRewards`. Rounds calls `roundDone(player, round, seconds)` at the results for everyone who pressed PLAY, except builders who placed nothing. Seconds run from the round start to the results, at most 180 per round.
- Private state `state.rewards`: `{week, nextDay, readyToday, days[7], total, todaySecs, tiers, firstGot, todayGot, owned, dot}`. `days` holds an item id or `{xp, shield}`. `firstGot` and `todayGot` use string keys `"1"` to `"6"`. `dot` means something was just earned or is ready.
- Item ids for DA-153: `HazardTrim`, `CardboardTower`, `TitlePancake`, `EmotePanic`, `HatGoldenAnvil` (then `HatSofa`, `HatWhale`, `HatHardHat` in later weeks), `TrailFeathers`, `LandConfetti`, `DanceSofa`, `WinWreckingBall`. Ownership lives in `Rewards` (`Rewards.owns(player, id)`), not in Progression.
- Rewards are given automatically when earned. There is no claim button, so nothing waits to be collected.
- Exactly once: each reward is decided in one UpdateAsync. Items are stored there. XP (`Progression.bonus`, per day and id) and Shields (`Boosts.grant`, receipt `reward:<id>`) wait in a pending list until granted. Reward XP still pending after more than a day is dropped, never paid twice.
- Test: `tests/Rewards.luau` (Studio, faked clock, 39 checks).
