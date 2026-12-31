# Everest Summit · DA-130 · Part 1

Ben · 31 December 2026 · [Source 66299f6](https://github.com/hazvisions-netizen/Towerblockdrop/tree/66299f6) · Local Studio preview awaiting Ben’s approval

[Watch one round](round.mp4) · [Compare four worlds](comparison.jpg) · [Look back from the climb](helmet.jpg)

![A hanging shelf cracks between the first two cranes](crack.jpg)

## What to look for

| Landscape capture | Check |
| --- | --- |
| [Building](build.jpg) · [First bay](left.jpg) · [Last bay](right.jpg) | Six materials, warm camp to the left, suspended ladders over the glacier and turquoise ice to the right. The full stacks obscure much of the valley. |
| [Crack](crack.jpg) · [Blocks](blocks.jpg) · [Powder](cloud.jpg) | At reveal the seam runs across the shelf. Seven blocks begin to fall at 0.3 s, the cloud rolls down at 0.8 s and clears by 2.6 s. |
| [Crowd](crowd.jpg) · [Countdown](countdown.jpg) | Clear sight lines after the slide. Warm anvil lighting, reduced wind. |
| [Impact](drop.jpg) · [Results](results.jpg) | The mountain falls into shade, the impact flashes and daylight returns. |
| [Yak](yak.jpg) · [Climber](climber.jpg) · [Tent](tent.jpg) | Original pack animal, goggles and axe, open fabric door with two bedrolls. |
| [Tea stop](corner.jpg) · [Icefall](over.jpg) | Boot tracks, rope and kettle. Extra downward inspection angle shows the route under the ledge. |
| [Yeti](yeti.jpg) · [Helmet](helmet.jpg) | One staged peek. The attachment marks a future camera position. Neither is an active event or a player camera yet. |

The comparison runs clockwise from top left through Ben’s mockup, Harbour, Everest and Moon. The Harbour and Moon images are existing release captures, fitted without changing their aspect ratios.

## Review passes

1. The first phone view hid the avalanche shelf, flattened the ice route, put flags too low, left the foreground bare and lost dark towers in shadow. Moved the cliff into its correct local frame, raised the route, lifted the pennants, dressed the rail edges and increased blue fill.
2. The face looked flat when the ice fell, the summit hid behind the name, the yellow climber clipped a tent, a beam crossed the kettle and the outer ledge ended square. Added ledges and facets, offset the summit, separated the models, moved tea clear and broke up the exposed corners. Rechecked the corners after the round capture.

## Test conditions

- Local Everest130.rbxl only. One Studio client and five DevMode bots. Simulated iPhone 13 landscape at 844 × 390, plus desktop at 1452 × 812. No physical phone or real multiplayer. Soft lighting. Clip is silent Studio capture at normal speed, with a restored brick design, early Ready after six seconds and forced anvil. Bot towers carry the other five materials. The model close-ups, helmet, overhead and outside bays use temporary inspection cameras. The gameplay clip uses the game camera.
- Two consecutive six-bay rounds reached results. Reviewed build, reveal, countdown, drop and results in both formats, inspected both outside bays and a full turn in four directions. Front, side and back model checks in Edit. Reduced motion test found no tumbling and zero visible powder or crack parts at countdown. No new game errors in the final run. Earlier setup checks caught an undefined constant in the builder and a separate inspection command error. Both were corrected.
- DevMode mapnow switches from Everest to Harbour, Skyscraper, Moon and back. Each return showed one active set, blue sky and 16.42 light. Harbour returned to 14 and sea, Skyscraper to 16.85. This local Moon copy uses the earlier sky implementation. This confirms the transition with that copy only. No Team Create edits or publishing.
- CheckYard passed with 1,050 permanent parts in Edit and 1,049 during Everest Play with the water stored. Six pads, six hooks, twelve masts, 40 crowd parts. Final scenery has 5,279 locked, anchored, non-colliding parts plus 43 client effect parts. Original sky faces and generator in [art/everest](https://github.com/hazvisions-netizen/Towerblockdrop/tree/66299f6/art/everest). No editable image APIs.
- Reset DevMode, stopped Play and restored the simulator. The final edge-only adjustment was checked in a separate building session with the same six materials on eight floors each. The round video predates the outer ledge additions and relocation of the kettle. The outer bay and tea pictures show the final positions.

### Frame times

Same Studio phone simulation, one client, five bots, six eight-floor towers. Sampled 150 RenderStepped intervals per map while building with recording off. Both were near the 60 fps cap. Memory is total client memory and includes loaded assets from earlier switches.

| Map | Mean | p95 | Longest | Client MB |
| --- | ---: | ---: | ---: | ---: |
| Everest | 16.65 ms | 17.45 ms | 17.64 ms | 3514 |
| Harbour | 16.66 ms | 17.46 ms | 17.97 ms | 3503 |

## Handoff

The first thing to improve in part 2 is the cliff depth through the gaps between full towers. The distant ridge and the repeated outcrops at the ends are still rough. The moving flags, drift, summit plumes, clouds, tents, climbing team, yak and reveal are in this build. The six small surprise scenes and the full yeti encounter stay in part 2.

To repeat locally, put the four [Studio builders](https://github.com/hazvisions-netizen/Towerblockdrop/tree/66299f6/studio) together as ModuleScripts, require BuildEverest in local Edit and install [Everest](https://github.com/hazvisions-netizen/Towerblockdrop/blob/66299f6/src/ReplicatedStorage/FirstDrop/Everest.luau) in FirstDrop. Only the local copy lists Everest as a disabled map with id, set and client all Everest, name Everest Summit and sea false. Use DevMode mapnow("Everest") to preview it. No changes to the shared map list, gameplay, cameras, other maps or published place.
