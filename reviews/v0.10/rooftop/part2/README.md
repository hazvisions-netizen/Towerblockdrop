# Skyscraper rooftop · part 2

Ben · DA-128 and DA-133 · 31 December 2026 · [418bc3d on the task branch](https://github.com/hazvisions-netizen/Towerblockdrop/tree/418bc3d)

[Watch one full round](round.mp4) · [First look](../README.md) · [Harbour reveal](../harbour.jpg) · [Original brief, top left](../../../../art/reference/map-mockups.jpg)

![First look on the left, detailed rooftop on the right. Reveal, building and anvil impact.](comparison.jpg)

## Phone landscape

| View | What to look for |
|---|---|
| [Build](building.jpg) | Moving cars through the gap, paved apron, room for all six towers |
| [Crowd reveal](reveal.jpg) | SKY 88 banks above the menu and sweeps the six plots |
| [Countdown](countdown.jpg) | The helicopter has left and the windows and avenue dim |
| [Drop](drop.jpg) | Cool fill separates timber from the darker buildings |
| [Results](results.jpg) | The warm skyline returns |
| [Lunch break](breaktime.jpg) · [BLOOM garden](garden.jpg) · [ORBIT receiver](satellite.jpg) | Hard hats, packed lunches, fruit, bulbs, and the roof-edge antenna |
| [Helipad](helipad.jpg) · [Pool](swim.jpg) · [Avenue](avenue.jpg) | Wind sock, loungers, crossroads and the bridge to the tunnel |

The roof and street close-ups from 6b9113a use a free camera in the landscape simulator. The game camera stays unchanged. The film is one continuous take with READY sent during the build and a normal reveal, countdown, drop and results. Silent review export from 819a03c. Commit 418bc3d adds a guard for running alongside the new map switcher.

### SKY 88 NEWS

[Front](sky88-front.jpg) · [Side](sky88-side.jpg) · [Tail](sky88-back.jpg). These three model views were posted during construction, before the surrounding city was finished. The original 114-part aircraft has a pilot, twin skids, four main blades, a tail rotor, navigation lights and an aiming lamp. The rotor and airframe move each frame. Traffic, boats, fan blades, steam, flags, plants, cables and signs move at a lower rate. Birds, a banner blimp, the cleaning platform, police lights and fireworks rotate during building. Reduced motion skips surprises and the beam.

## Review passes

The first comparison exposed three weaknesses. The flyby hid behind a crane, an elevated road ended in the air, and the rear skyline stopped just behind the stands. We moved the flight path into clear sky, built a supported ramp and tunnel, and wrapped a second skyline around the back. We also adjusted the canopy, put the lift on visible suspension lines and varied cloud profiles. In the second review, the bright lamp washed out the centre bays. The final version uses three softer beam layers. The road reads best while building. Fine details on distant roofs are deliberately simpler than the pump station and nearby stories.

## What was slow

Three fresh Play starts at 844×390. Same six-bay High Rise build, client RenderStepped p95 in ms over 65 frames after each toggle settled. Only the named group was changed, then restored. Harbour here is a client-side approximation with the rooftop removed and default daylight restored. Its original atmosphere was unavailable to the part 1 cleanup. The full-round comparisons below use the restored harbour atmosphere.

| Build view | Run 1 | Run 2 | Run 3 | Median |
|---|---:|---:|---:|---:|
| Part 1 | 37.74 | 38.21 | 40.14 | 38.21 |
| Window text off | 37.20 | 31.44 | 39.48 | 37.20 |
| Sky panels off | 37.25 | 35.35 | 41.05 | 37.25 |
| Neon off | 36.44 | 36.80 | 43.51 | 36.80 |
| Scenery shadows off | 36.15 | 34.71 | 43.11 | 36.15 |
| Movement off | 36.28 | 36.81 | 42.68 | 36.81 |
| Only distant window text off | 32.29 | 33.17 | 36.90 | 33.17 |
| Harbour reference | 35.52 | 34.97 | 38.15 | 35.52 |

Whole client memory for the original rooftop rose from 3,017 to 3,041 to 3,081 MB across starts. Timing drift also shows in the third run. Distant typeset windows were the clearest repeatable cost. Keeping just the near ones cut the sampled build UI render pass from 43,268 triangles and 326–327 draws to 8,168 triangles and 91 draws in the first detailed pass. That pass used 1,942 parts and measured 37.71 / 36.84 / 38.01 ms during build / reveal / drop. A second pass with 1,947 parts hit 40.10 / 38.19 / 38.25 vs 33.56 / 33.04 / 34.47 for harbour. Screenshots during this comparison added noise.

The final candidate trims the far skyline, limits small prop shadows, batches changes to window brightness into steps and slows secondary movement on busy frames. The helicopter still moves every frame. The new southern skyline closes the edge visible in the first free-camera sweep.

## Paired acceptance

Three fresh Play starts with the same six High Rise designs and anvil in each. One full rooftop round, then one full harbour round per start, no camera grabs or video during measurement. The build uses all 15 seconds. A local test script swaps the scenery at RESET. The first two runs use 819a03c, the last uses 418bc3d with the same preview behaviour.

Values are phase p95 frame times in milliseconds, recorded with RenderStepped. A positive gap means the rooftop was slower. MB is the median of whole Studio client memory at phase exit. Both sets are loaded in Studio, one in temporary storage. The numbers cannot isolate either map’s memory footprint.

| Phase | Harbour p95 ms | Rooftop p95 ms | Median gap ms | Harbour / roof MB |
|---|---|---|---:|---:|
| BUILDING | 35.42 · 35.49 · 31.05 | 34.70 · 35.08 · 32.24 | -0.72 | 3277 / 3272 |
| OBJECT_REVEAL | 31.78 · 32.87 · 30.87 | 35.51 · 42.11 · 32.40 | 3.73 | 3276 / 3274 |
| COUNTDOWN | 33.59 · 33.38 · 30.90 | 36.19 · 37.54 · 31.46 | 2.81 | 3276 / 3276 |
| DROP | 40.65 · 33.97 · 33.44 | 37.40 · 35.14 · 34.99 | 1.17 | 3278 / 3277 |
| RESULTS | 36.80 · 32.72 · 31.10 | 36.30 · 38.04 · 33.29 | 3.58 | 3284 / 3278 |

**Performance acceptance remains open.** The rooftop beat the harbour median during building. The largest remaining gap was 3.73 ms at reveal. The full-round median drop p95 was 35.14 ms versus 33.97 ms. In the original part 1 runs the rooftop measured 42.53 / 43.60 / 40.38 ms versus 36.03 / 38.75 / 39.24 ms for harbour. The original runs included still captures. Use the three new pairs for the current comparison.

The short RESET window returning to rooftop included a 94–99 ms frame in all three starts. The standalone harness swaps the entire set without DA-118’s cover. Check the actual switch on hardware before accepting this cost. The next performance pass should profile the wide crowd view during reveal, then the return to rooftop. Whole-client memory continued to drift between starts.

| Check | Actual result |
|---|---|
| Landscape 844×390, desktop 1452×812 | Reviewed building, wide crowd, reveal, countdown, impact and results. Phone uses Studio’s scaled capture. Gameplay and the HUD remained visible. The helicopter briefly touches the frame edge as it enters or exits. |
| Normal anvil rounds | Three paired runs plus separate film takes. The recorded tower loses three floors and wins with five. A separate early take showed a wipeout. |
| Sweep and departure | Beam centre passed beyond x ±60 in each measured reveal. Last visible aircraft position was sampled 0.09–0.16 s before the countdown. No active aircraft in countdown or drop. |
| Local lifecycle | Ten client cycles gave identical baseline light snapshots and zero leftover beams or emitters. Each start had three beams and five emitters. Also switched off and on mid-countdown with the aircraft parked. |
| Reduced motion | In the desktop arena, the lamp stayed off in the sampled reveal and the helicopter parked for countdown. |
| World and source | CheckYard passed with 1,772 parts before and 2,981 after, including 249 harbour parts, 40 crowd parts, six pads and six hooks. Final source comparison passed, final Play console checks clean. Stopped Play and reset DevMode. During early testing a diagnostic queried Rooftop while the harbour was active and logged an AssistantCommand error. No corresponding game error. |
| Outstanding | Real phone frame time, physical controls, six human clients, late joining under DA-118 and Ben and Haz approval. The prototype harness did not exercise every randomly selected surprise on video. |

## Local test method and handoff

* This was the disconnected Roof128.rbxl preview, using Soft lighting, one Studio player and five DevMode bots. No uploads, Team Create writes or publishing. No changes to gameplay, pads, cranes, crowd platform, round timings or rewards.
* The original harbour has 249 scenery parts in a yard of 1,050. Part 1 adds 722, part 2 adds 1,931 of 2,000 in local Edit. Only one set is present during a measured round. The builder checks its ownership tag and finishes the new set before removing its previous build. The parts are anchored, non-colliding, non-touching and excluded from spatial queries. No new real lights. Rooftop limits the existing drop lights to four.
* For DA-118, move the complete set into or out of Workspace.DropYard.Scenery as Rooftop. The switcher alone moves Harbour, Harbor and Baseplate. Keep Scenery and the stored originals. Set client to Sunset in Maps only after approval. In a disconnected file without MapClient, DropClient observes set changes, applies Sunset.day, passes Sunset.dusk to DropLight and calls Sunset.start(root). Forward snapshots through update(state), stop once and restore daylight on removal. DropLight.setDusk(nil) restores its original dusk. If MapClient is present, it alone runs the lifecycle. Haz has a note to replay the last snapshot on mid-round entry.
* The local harness moved whole sets through temporary server storage at RESET in Play. Separately, repeated client removal and reattachment checked cleanup, original atmosphere, sky and day values. These checks exercise the contract independently of Haz’s actual switcher.
* In local Edit, place the five studio modules together and require a fresh BuildRooftop alongside RooftopKit, RooftopCity, RooftopRoof and RooftopChopper. The local-only guard rejects cloud places. Client sources are FirstDrop/WorldLife, Sunset and DropLight plus StarterPlayerScripts/DropClient. Do not enable the map without DA-118 and Ben and Haz approving the visuals.
