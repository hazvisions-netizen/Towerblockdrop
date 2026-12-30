# V0.1 · The First Drop

**Ben · 30 December 2026 · Retrospective**

Reviewed gameplay commit [02977a73a2a9a6d23e5ca80ef64a1ca254889ab9](https://github.com/hazvisions-netizen/Towerblockdrop/commit/02977a73a2a9a6d23e5ca80ef64a1ca254889ab9)

[Review index](../README.md) · [Testing evidence](testing.md) · [Download the sofa round](ben-sofa-round.mp4) (29 seconds, silent, 530 KB)

This first playable baseline introduced six bays, five stackable materials, 150 build credits and an eight-floor cap. Each round reveals a bowling ball, sofa or anvil. The server scores supported floors, then integrity and lower spend. Players can watch the arena, earn session wins and reuse their design. There is no earlier version for visual comparison.

## Sofa drop and reset

The clip combines original solo captures with a cut during results. It shows the build, impact and return to building. The full recording stays outside Git.

| Round sequence | Next step |
| --- | --- |
| ![Three wood floors leave 120 credits](screenshots/ben-02-wood-stack.jpg)<br>Three wood floors leave 120 credits. | ![Eight wood floors reach the cap with 70 credits left](screenshots/ben-03-floor-limit.jpg)<br>Eight wood floors reach the cap with 70 credits left. |
| ![The sofa appears over the tower](screenshots/ben-04-sofa-reveal.jpg)<br>The sofa appears over the tower. | ![Two seconds remain before release](screenshots/ben-05-countdown.jpg)<br>Two seconds remain before release. |
| ![The sofa breaks the upper floors and fragments scatter](screenshots/ben-06-impact.jpg)<br>The sofa breaks the upper floors and fragments scatter. | ![Four supported floors survive with 285 HP](screenshots/ben-07-sofa-result.jpg)<br>Four supported floors survive with 285 HP. |
| ![The preview clears while the bays reset](screenshots/ben-08-reset.jpg)<br>The preview clears while the bays reset. | ![The next build restores eight floors and 70 credits](screenshots/ben-08b-restored.jpg)<br>The next build restores eight floors and 70 credits. |

## Arena and mobile simulation

![Solo Arena camera showing all six bays and one occupied plot](screenshots/ben-01-arena.jpg)<br>Solo Arena camera showing all six bays and one occupied plot.

The spectator buttons switched between Arena and the same player's bay. **Multiplayer spectating remains unverified.** Capture two occupied bays and switch targets in a multi-client test for DA-009 and DA-010.

| Steel build | Anvil outcome |
| --- | --- |
| ![Three steel floors use all 150 credits in simulated landscape](screenshots/ben-09-mobile-budget.jpg)<br>Three steel floors use all 150 credits in simulated landscape. | ![The anvil leaves two steel floors and 98 HP](screenshots/ben-10-anvil-result.jpg)<br>The anvil leaves two steel floors and 98 HP. |

## Known issues and open work

The solo zero-survivor screen still displays #1. Results wrap on the simulated phone. A tall wood stack partially collapsed, while a smaller stack collapsed entirely. Different payloads and builds limit strength comparisons.

[Register](../../docs/TASKS.md) · DA-002–008 cover controls, validation, timing, drops, damage, scoring and cleanup. DA-009–012 cover isolation, cameras, phone layouts and rewards. DA-013 covers arena restoration. All twelve acceptance tasks remained unclaimed at review time.

## Source

- [Rounds](../../src/ServerScriptService/Rounds.server.luau), [Damage](../../src/ServerScriptService/Damage.luau) and [Scoring](../../src/ServerScriptService/Scoring.luau) govern the round and outcome.
- [FirstDrop modules](../../src/ReplicatedStorage/FirstDrop/) contain Materials, Objects, Tower, Plots, Parts, Effects, HUD and View.
- [DropClient](../../src/StarterPlayer/StarterPlayerScripts/DropClient.client.luau) connects the interface. [BuildYard](../../studio/BuildYard.luau) recreates the arena.

## Haz acceptance supplement (30 December 2026)

Appended by Haz for DA-019: [per-task acceptance verdicts, coverage and captures](haz-acceptance.md), tested on 58aa833. Ben's retrospective above is unchanged.
