# V0.7 · Shared client integration

Ben · 2026-12-30 · [3c9ada1](https://github.com/hazvisions-netizen/Towerblockdrop/tree/3c9ada1c6374b11de289a94ce2a245ea542ba37a)

Team Create v21, reconciled with Haz’s concurrent adapter in [08e38fe](https://github.com/hazvisions-netizen/Towerblockdrop/commit/08e38fe4dc8d94cf64df478cdd84390ad58bd6f7). This build combines the V0.5 progression and onboarding work with Haz’s six payloads and the V0.7 collection. Compared with V0.4, players can see the source of each round’s XP, records and level changes. The server shares three appearance flags. Profiles and challenge progress travel only to their owner.

See [test evidence](testing.md). The client changes are in FirstDrop/HUD, Collection, Hints, Style, YardDetail and DropClient. Server changes are in ServerScriptService/Progression. Purchases remain disabled. The existing art/launch exports are gameplay reference drafts only.

## Gameplay evidence

[Full round with sound, 21 seconds](ben-loop.mp4) · [Two-client log](ben-clients.json) · [Acceptance details](testing.md)

The recording and gallery use Studio solo Play with developer bots. The multiplayer log comes from a separate two-client run.

| Capture | What to check |
| --- | --- |
| [entry](screenshots/ben-entry.jpg) | First-session build and skip prompt |
| [arena](screenshots/ben-arena.jpg) | Six bays in overview |
| [building](screenshots/ben-building.jpg) | Costs and four stacked materials |
| [reveal](screenshots/ben-reveal.jpg) | Wide stitched Mattress |
| [impact](screenshots/ben-impact.jpg) | Mattress descent |
| [collapse](screenshots/ben-collapse.jpg) | Upper floors breaking on the right |
| [results](screenshots/ben-results.jpg) | Scoring before rewards |
| [rewards](screenshots/ben-rewards.jpg) | Participation, four surviving floors and a new record |
| [collection](screenshots/ben-collection.jpg) | Gear locks and daily challenge |
| [rival](screenshots/ben-rival.jpg) | Kettlebell silhouette while watching Bot1 |
| [bell](screenshots/ben-bell.jpg) | Low-motion rival impact with sound muted |
| [portrait](screenshots/ben-portrait.jpg) | Simulated phone gear controls |
| [landscape](screenshots/ben-landscape.jpg) | Simulated landscape challenge row |

The previous marketing exports remain reference drafts. DA-060 needs real hardware and DA-065 needs an authorized human playtest.
