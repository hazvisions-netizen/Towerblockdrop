# Fresh towers and saved credits

DA-157 · V0.10 · Ben · 2 January 2027 · [05f1e91 · code and architecture](https://github.com/hazvisions-netizen/Towerblockdrop/tree/05f1e91)

Local Studio review only. No shared changes or publish. The server keeps the incoming balance until the round succeeds. An empty final pad preserves it. Every player starts the next build with no floors and no shield mark. Only Studio bots repeat their test design.

[Watch three full rounds with game sound](three-rounds.mp4) · Desktop, one Studio player and three bots. Each round runs at normal speed. Studio recorded up to 30 seconds per take, so a local test fixture held the empty interval after each clear. The edit cuts those waits. The 66.63-second clip has stereo game audio.

| Moment | Phone landscape | Desktop |
|---|---|---|
| Empty player bay, bot stacks retained | ![Phone empty](phone-empty.jpg) | ![Desktop empty](desktop-empty.jpg) |
| 30 left on the last edit | ![Phone next](phone-next.jpg) | ![Desktop next](desktop-next.jpg) |
| Survivors pop from the top after results | ![Phone clear](phone-clear.jpg) | ![Desktop clear](desktop-clear.jpg) |
| 150 base plus 30 saved | ![Phone saved](phone-saved.jpg) | ![Desktop saved](desktop-saved.jpg) |
| Savings capped even after a cheap build | ![Phone max](phone-max.jpg) | ![Desktop max](desktop-max.jpg) |
| One Move refers to last round | ![Phone one-move](phone-one-move.jpg) | ![Desktop one-move](desktop-one-move.jpg) |

[Landscape right, reduced motion](phone-right.jpg). Studio’s iPhone 13 simulator used 844 × 390. Captures are scaled by Studio. Desktop viewport was 1452 × 812.

## Ten consecutive builds

One Studio client and three bots, DevMode accelerated phases. The human player's opening stack was empty. Each bot kept its 3, 4 or 1 floors. The server traces below matched the expected personal budget, spend and next opening balance. Round 13 opened at 200 with 50 carried. The switch from Rooftop to Harbour between 8 and 9 kept the 30.

| Round | Mode | In | Budget | Floors built | Spend | Next | Held | Close |
|---|---|---:|---:|---:|---:|---:|---:|---|
| 3 | standard | 50 | 200 | 7 | 200 | 0 | 7 | Ready |
| 4 | standard | 0 | 150 | 4 | 149 | 1 | 4 | Ready |
| 5 | tight | 1 | 121 | 1 | 10 | 50 | 0 | Ready |
| 6 | standard | 50 | 200 | 0 | 0 | 50 | 0 | Idle |
| 7 | tight | 50 | 170 | 0 | 0 | 50 | 0 | Build then reset |
| 8 | highrise | 50 | 250 | 5 | 220 | 30 | 5 | Ready |
| 9 | standard | 30 | 180 | 5 | 150 | 30 | 4 | Timeout |
| 10 | standard | 30 | 180 | 1 | 10 | 50 | 0 | Ready |
| 11 | tight | 50 | 170 | 5 | 160 | 10 | 5 | Ready |
| 12 | highrise | 10 | 210 | 12 | 120 | 50 | 9 | Ready |

## Targeted checks

- Pass. Same Standard round, two Studio clients showed 180 and 150. Both sent three Steel, Concrete and another Steel. The richer player placed four floors for 167 and saved 13. The other placed three for 132 and saved 18. Neither could overspend.
- Pass. A third client joined after the start and entered next round with zero. An unused shield mark was removed via Undo with stock unchanged. The normal daily grant then added one. A deliberate exception during reset after a shield spend returned stock to 3, discarded the staged 50 and restored the prior 13, 0 and 0 balances. All new stacks were empty, with no shield mark.
- A player left and Studio added a new fourth identity with zero. Returning with the identical account inside the same server remains unverified. The test server keys savings by Player instance and deletes that entry on leave.
- Pass. FreshRounds, Progression, Resilience, MockReceipts and ChallengeSelection. The old challenge test used a retired interface. Updated the test to press the actual Next button and retain the stable-ID assertions. No change to the collection code.
- DA-158. Scripted virtual touches placed 12 Wood in 3.00 seconds in a 15-second High Rise build. This measures repeated input, not human choice time. One Wood can wipe out and still bank the maximum. High Rise with 50 extra allowed five Steel for 220 and still carried 30. Check deliberate cheap losses, tie-breaks and mixed material choice on physical phones before tuning. No balance changes.

- Local CheckYard passed before and after. 1,050 yard parts, six pads and hooks, five scenery counts matched. All 60 sources and editor buffers matched the branch. No new gameplay errors in the final run. Earlier test-fixture errors were corrected. The intentional failure was isolated to the multiplayer test. DevMode reset, simulator restored and temporary scripts removed.
- Credit animation retested on desktop and simulated landscape after moving the incoming coins below the icon to keep the digits visible. The capture shows 150 and +30 SAVED, then 180. The reduced-motion check used a simulated phone. Physical device timing remains with DA-158 and same-account rejoin with DA-163.

[Architecture and Studio command](https://github.com/hazvisions-netizen/Towerblockdrop/blob/05f1e91/docs/ARCHITECTURE.md#fresh-rounds-da-157)
