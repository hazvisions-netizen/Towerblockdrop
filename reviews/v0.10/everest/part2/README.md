# Everest Summit · DA-130 · Part 2

Ben · 31 December 2026 · [Source 8d3d8bf](https://github.com/hazvisions-netizen/Towerblockdrop/tree/8d3d8bf) · Local preview for Ben

[Watch the round](round.mp4) · [Meet the yeti](yeti.mp4) · [Part 1 on the left, part 2 on the right](compare.jpg) · [Mockup and Moon reference](../part1/comparison.jpg)

![A wall of powder rolls down the open western face behind six eight-floor towers](powder.jpg)

## Landscape review

| Capture | What to look for |
| --- | --- |
| [Build](build.jpg) · [First bay](left.jpg) · [Last bay](right.jpg) | The ice clefts, bridges and tiny tents are visible in strips between towers. The camp sits on the left and the lift on the right. |
| [Fracture](crack.jpg) · [Blocks](blocks.jpg) · [Powder](powder.jpg) | A bright fault opens across the hanging shelf. Blocks fall at 0.30 s, bounce and throw chips. A blue and cream wave follows at 0.80 s. |
| [Crowd](crowd.jpg) · [Countdown](countdown.jpg) · [Drop](drop.jpg) · [Results](results.jpg) | The summit sits beside the object name. The slope clears before countdown. The mountain dims, the anvil hits, daylight returns. |
| [Rope team](ladder.jpg) · [Gust](gust.jpg) · [Sled](sled.jpg) | The last climber wobbles, a climber hangs from a tent and a sled jumps the pass. |
| [Snowball](snowball.jpg) · [Eagle](eagle.jpg) · [Yak](yak.jpg) | A much bigger snowball comes back, the bird banks and a yak shakes snow onto its keeper. |
| [Yeti](yeti.jpg) · [Tracks and fur](tracks.jpg) | Every twelfth build replaces the usual scene. The yeti looks around, blinks, waves and ducks away. |
| [Kitchen](kitchen.jpg) · [Sleeping yak](sleep.jpg) · [Snowman](snowman.jpg) | Stove, drying socks, a resting pack animal and the snowman beside the climbers. |
| [Climb](climb.jpg) · [Winch](winch.jpg) · [Icefall](glacier.jpg) · [Helmet](helmet.jpg) | Wind meter, crate lift, rope ladders, ledge gear, route and future climber camera marker. |

## Replay locally

Open the saved local Everest130.rbxl and use Studio Play. In the server command bar, run `game.ServerStorage.DropDev:Invoke("mapnow","Everest")`. In the **client** command bar during building, run

```lua
workspace.DropYard.Scenery.Everest.Powder.Replay:Fire("Yeti")
```

Swap Yeti for Ladder, Gust, Sled, Snowball, Eagle or Yak. The replay event exists only in Studio. Normal play selects by the replicated round number and starts three seconds into building. The trail is chosen once when the scene starts. If the pass is off screen, a smaller version plays closer to the ledge. A rapid camera change can still crop it. Every traveller updates on RenderStepped.

## Two review passes

Compared with [part 1](../part1/README.md), the bottom-left [mockup](../../../../art/reference/map-mockups.jpg) and Moon. Rechecked changes in the local game.

1. Grey summit, noisy slope, hard-to-see camp, repetitive front shelf, paw obscuring the face. Warmed and broadened the ridge, grouped the shaded rock, shifted the distant camp, varied the cornice and turned the wave outwards.
2. Hot highlights, crowded kitchen, gaps beneath far tents, loose ladder anchors and hair behind MENU. Rebalanced the sunlit facets, spaced out the mess area, extended the buttress, tied the ladder ends into ice and lowered the yeti. Also moved the tracks out from under containers and checked them close up.

**Weakest view** — The normal build camera still flattens the vertical distance between the icefall and camp. The inspection angle shows the depth better. The front edge of the original concrete slab is at y 4. A strip remains exposed to keep the height restriction and leave the yard intact.

## Checks and limits

- **Local Studio only.** One client plus five DevMode bots. All six materials distributed over six eight-floor towers. Three consecutive Everest rounds reached results and reset. Standard rules and anvil forced. Early Ready at 8.22 s in the normal-speed recording, and at 4.7 s in a separate reduced-motion run. Snowball had already begun in that early exit.
- **Reveal.** In three final rounds the latest visible powder, crack or playing sound was at 2.599, 2.598 and 2.600 seconds. No visible avalanche effects or playing cues remained at the countdown checks. The two sound effects loaded and played together at peak. They use the existing [shale and rock recordings](../../../../docs/AUDIO.md) 9119044475 and 9118588165 with the game volume. The round recording contains a short crack and a low thud that trails off quickly. The rumble is less sustained than the visual wave. The yeti clip is silent. Phone playback and whether a new player notices immediately still need human feedback.
- **Views.** Reviewed the real build, crowd, reveal, countdown, drop and results cameras on simulated 844 × 390 landscape and 1452 × 812 desktop. Both outside bays, the full turn and detail shots used temporary inspection cameras in Play. The desktop pass included reduced motion. The six scenes and yeti also ran via local replay with a full and an empty player bay. Some shots have long timers because DevMode held building open. Normal-speed round footage preceded the final relocation of tracks, sleeping yak and alternate close framing. Updated detail pictures show these changes.
- **Map changes.** Forced from Everest to Harbour, Rooftop and Moon and back to Everest each time. One set visible. Everest restored its blue sky and 16.42 time. Harbour returned to its own sky and 14, with no powder folder. Rooftop returned to 16.85. This file has an earlier version of the Moon sky. No live map rotation or exact comparison with the latest Moon. No new game errors in the final console. One earlier inspection command queried a nil value outside the game script.
- **World.** 10,264 anchored, locked, non-colliding scenery parts before client effects. CheckYard OK with 1,050 permanent parts in Edit and on Harbour, 1,049 on Everest with the sea stored, six pads, six hooks, twelve masts and 40 crowd parts. DevMode reset, Play stopped, simulator restored. No Team Create, camera, gameplay, other map or publish changes.
- **Performance.** One paired sample before the final trail and prop adjustments. Six full towers in building, 150 RenderStepped intervals each on simulated landscape, recording off. Studio total client memory includes assets retained across switches.

| Map | Mean | p95 | Longest | Client MB |
| --- | ---: | ---: | ---: | ---: |
| Everest | 16.64 ms | 17.37 ms | 17.47 ms | 3837 |
| Harbour | 16.66 ms | 17.39 ms | 17.54 ms | 3823 |

Both were near the 60 fps cap. These figures do not predict physical phone or peak avalanche performance. Real multiplayer, phone testing and Ben’s visual approval are open.

## Files

The [five Studio modules](https://github.com/hazvisions-netizen/Towerblockdrop/tree/8d3d8bf/studio) are BuildEverest, EverestRange, EverestCamp, EverestEdge and EverestExpedition. Require BuildEverest with its four siblings in local Edit only. [Everest.luau](https://github.com/hazvisions-netizen/Towerblockdrop/blob/8d3d8bf/src/ReplicatedStorage/FirstDrop/Everest.luau) owns the sky, light, ambient movement, avalanche and scenes. The local copy retains the disabled DevMode-only map entry from part 1. No new uploads.
