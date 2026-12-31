# Moon Base · part 1 · DA-129

Ben · 31 December 2026 · [Source on ben/DA-129-moon](https://github.com/hazvisions-netizen/Towerblockdrop/tree/456e37957548db624eaa00fe69fe29ad1c9d65d0) · local Studio preview. **Waiting for Ben’s visual review.** No shared map entry, uploads or publication.

[Watch the round](round.mp4) · [Compare the maps](comparison.jpg) · [Look down from the rocket](rocket-cam.jpg)

![The rocket passes the crowd as the anvil is announced](reveal.jpg)

| Landscape view | What to look for |
| --- | --- |
| [Arena](arena.jpg) · [Building](building.jpg) | The crater road curls below the left edge. Cyan domes and the pink greenhouse sit behind it. |
| [Reveal](reveal.jpg) · [Countdown](countdown.jpg) | The M7 lifts to the left of the name banner, then leaves the sky clear for the drop. |
| [Drop](drop.jpg) · [Results](results.jpg) | Cooler light for the falling anvil. The daylight colours return as the scores come up. |
| [Rocket](rocket.jpg) · [Rover](rover.jpg) · [Crew](astronaut.jpg) | Engine bells and service arm, six wheels and a little driver, striped suit and lit visor. |
| [Deck](corner.jpg) · [Camera marker](rocket-cam.jpg) | Oxygen bottles, tools and a spare helmet. The downward shot tests the attachment in a slowed launch with a temporary 80° lens. DA-141 remains separate. |

![Top row Moon and the concept. Bottom row Harbour and Skyscraper.](comparison.jpg)

The comparison uses [Harbour](harbour.jpg), the project mockup and the Skyscraper part 2 reveal. The colony has a clearer silhouette and more depth than Harbour. Its broad crater faces are still simpler than the concept, especially from above.

### What changed after looking at the pictures

- The first planet washed out and stretched at the edge of the phone lens. A circular billboard now carries moving continents, cloud bands and a blue rim.
- A first change took the rocket behind MENU. It now banks right after clearing the service arm and appears in the gap between towers, even with [all six at 12 floors](high-rise.jpg). Its lamp shuts off before the dusk effects take over.
- The reverse view exposed a sparse rim. Added a second layer of blue rock and checked the view again. The broad ledges would be my first detail pass in part 2.

The day and dusk values live in `FirstDrop/Moon`. Per-map light options in `DropLight` and `Sunset` retain Harbour and Rooftop behaviour. `DropClient` remembers one latest phase for any map. `studio/BuildMoon.luau` assembles MoonSky, MoonBase, MoonRocket, MoonRover, MoonCrew and MoonDeck with RooftopKit. It only replaces its own marked set.

### Checks

**Three fresh Play starts on c76e7a5** in the same local Studio process. Each run used the iPhone 13 landscape preset (844 × 390, 749 × 388 camera viewport), one player and five DevMode bots, High Rise, 72 floors, the same stacks and anvil, Harbour first, then Moon, then back to Harbour. The regular server switcher and client cover ran with an in-memory test registration. The setup round was skipped and building shortened. Reveal and drop ran at normal speed. No video capture during sampling.

Across the three runs the median of the reveal p95s was **17.39 ms on Moon vs 17.37 ms on Harbour**. Drop was **17.41 vs 17.42 ms**. These are RenderStepped intervals on a PC in a background Studio instance. The roughly 60 Hz cap can hide rendering cost. Earlier, under different Studio load, a paired launch measured 40.51 vs 35.90 ms and drop 41.54 vs 38.49 ms. Those readings are kept separate. A real phone is the deciding test.

| Play | Map and phase | Frames | Median ms | p95 ms | Worst ms | Client MB |
| --- | --- | ---: | ---: | ---: | ---: | ---: |
| 1 | Harbour reveal | 179 | 16.51 | 17.46 | 46.68 | 2881.3 |
| 1 | Moon launch | 181 | 16.61 | 17.42 | 41.47 | 2903.8 |
| 1 | Harbour drop | 303 | 16.66 | 17.45 | 17.80 | 2884.7 |
| 1 | Moon drop | 300 | 16.70 | 17.37 | 17.63 | 2916.9 |
| 2 | Harbour reveal | 182 | 16.42 | 17.34 | 45.42 | 2964.6 |
| 2 | Moon launch | 182 | 16.62 | 17.36 | 43.46 | 2982.6 |
| 2 | Harbour drop | 301 | 16.71 | 17.37 | 17.82 | 2969.0 |
| 2 | Moon drop | 304 | 16.69 | 17.41 | 17.57 | 2992.4 |
| 3 | Harbour reveal | 181 | 16.60 | 17.37 | 48.21 | 3025.9 |
| 3 | Moon launch | 181 | 16.68 | 17.39 | 43.49 | 3042.6 |
| 3 | Harbour drop | 304 | 16.69 | 17.42 | 17.79 | 3031.2 |
| 3 | Moon drop | 302 | 16.68 | 17.45 | 17.87 | 3057.0 |

Memory is Studio client total at the end of each phase, sampled at the following signal. Moon was 17–23 MB higher at reveal and 23–33 MB higher at drop. Some of the increase can be warm-up or caching. These are not isolated asset costs.

| Play | To Moon, worst ms | Back to Harbour, worst ms | Live Moon / Harbour parts |
| --- | ---: | ---: | ---: |
| 1 | 33.60 | 31.88 | 971 / 249 |
| 2 | 30.92 | 33.97 | 971 / 249 |
| 3 | 32.80 | 34.11 | 971 / 249 |

Switch samples cover 1.9 seconds from the client's MapSeq change. The Moon set has 947 stored parts including 96 for the rocket and gantry, two 69-part rovers, 79 crew parts, 59 deck parts, seven sky parts and 568 base parts. It adds 24 reusable dust pieces in Play. The dish and Earth turn, two rovers run their routes, one astronaut hops and another drifts on a tether. These movements pause for countdown and destruction. The launch lamp turns off before the impact lights. Daylight went from 14 to 16.42 and back to 14 on each switch. Moon dusk reached 16.70.

**Final flight path, 456e379.** A fourth fresh pair after the sightline correction measured Harbour / Moon reveal p95 17.40 / 17.38 ms and drop 17.39 / 17.41 ms. Worst reveal 47.88 / 43.55 ms. Client memory at reveal 3098.4 / 3107.0 MB and at drop 3106.4 / 3114.9 MB. Switch peaks 32.49 ms in, 32.85 ms back. Both rounds had 72 floors and the same part counts.

### Coverage and limits

- Passed in local Studio with one player and bots. Three complete paired trials and a final confirmation, real MapSwitcher and MapClient in both directions. No game errors observed. DevMode overrides cleared and CheckYard passed before and after with 1,050 permanent parts, 249 Harbour, 40 Crowd, six pads and six hooks.
- The initial test registration ran outside the game script context. Both rounds stayed on Harbour. Excluded that run and verified MapSeq, live set counts and the phase lighting in every reported pair.
- Desktop and landscape previews covered arena, building, reveal, countdown, drop and results. All six materials appear in the recording. The Earth can crop at the desktop edge. Looking all the way around from above showed continuous terrain and a quieter far side. No obvious sky seam appeared. The deck is detailed on one corner only.
- Reduced-motion and late-phase start/stop checks used local fixtures on the earlier visual pass. Calm launch suppressed the lamp. The rocket cleared the frame for countdown and drop. Animation and temporary instances cleaned up. No real second client, networked late join, physical phone, low-memory handset or sustained thermal test.
- Gameplay stills and silent clip use the corrected flight. Building is shortened in DevMode, then normal reveal through results. Model close-ups, arena, Harbour and the marker test are from the earlier 337b1fe pass. The high-rise check uses a slightly slowed reveal. The live rocket camera, full scenery detail and approval to integrate are outstanding.
