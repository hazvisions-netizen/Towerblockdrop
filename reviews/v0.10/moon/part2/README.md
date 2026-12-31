# M7 • Moon Base / DA-129
Ben · V0.10 · 31 December 2026 · [Source a155a30](https://github.com/hazvisions-netizen/Towerblockdrop/tree/ben/DA-129-moon) · **Local Studio preview for approval**

[Watch the round](round.mp4) · [Launch from the rocket](rocket-cam.jpg) · [Compare the maps](comparison.jpg) · [Part 1](../part1/README.md)

![M7 leaving the launch pad during the Anvil reveal](reveal.jpg)

## Gallery

| Camera | What to look for |
|---|---|
| [Arena](arena.jpg) · [First bay](bay1.jpg) · [Last bay](bay6.jpg) | Deck depth, boundaries and the two outboard towers. These use View.apply on a live building snapshot, so the build overlay stays on. |
| [Building](building.jpg) · [Countdown](countdown.jpg) | Six material colours, material cards and stat card over the colony. |
| [Drop](drop.jpg) · [Last floor](clutch.jpg) · [Results](results.jpg) | Anvil hits, one surviving floor and the returning rocket. |
| [Launch site](rocket.jpg) · [Ascent](rocket-cam.jpg) · [High point](rocket-high.jpg) · [Return](rocket-return.jpg) | Service arms, the crater and mine, and the side attachment looking down. The live TV cut remains separate in DA-141. |
| [Deck](deck.jpg) · [Repair shop](workshop.jpg) · [Cards](cards.jpg) · [Coffee](coffee.jpg) | Moon covers above the yard cargo and a break between repairs. |
| [Helmet garden](planter.jpg) · [Sweeper](vacuum.jpg) · [Glove](glove.jpg) | Small details near the player rail. |
| [Solar array](solar.jpg) · [Dish](dish.jpg) · [Lander and fuel truck](lander.jpg) | Eastern utility district. |
| [Dome loop](loop.jpg) · [Greenhouse](hydroponics.jpg) · [Crops](atrium.jpg) | The western lab, fruit beds and gardener. |
| [Elevator](elevator.jpg) · [Lowlands](lunar-road.jpg) · [Old wreck](wreck.jpg) · [Outpost](outpost.jpg) | The west lift and the trail to the crashed lander. |
| [Crater](crater.jpg) · [Mine](mine.jpg) · [Train](train.jpg) | Escarpment, crystal drill and suspended rail. |
| [Buggy](buggy.jpg) · [Tanker](tanker.jpg) · [Hauler](hauler.jpg) · [Surveyor](surveyor.jpg) | Four vehicles on two tracks. |
| [Welder](weld.jpg) · [Golf](golf.jpg) · [Porters](porters.jpg) | Maintenance, recreation and a shared load. |

### Build surprises

[Convoy](expedition.jpg) · [Flag jump](flag.jpg) · [Satellite over Earth](satellite.jpg) · [Airlock greeting](airlock.jpg) · [Meteor dust](meteor.jpg) · [Toolbox chase](chase.jpg)

These are directed Studio close-ups. The test selected each round and event age in a temporary local preview. It used the game animation code. A standard build schedules one scene at 10–15 seconds. Early READY can end building before it plays. The satellite in particular is hard to see from the downward building angle.

![Left to right, Moon part 2 and part 1, concept and Skyscraper, Moon building and Harbour](comparison.jpg)

## What changed after review

Against the concept, Harbour and Skyscraper, the first pass exposed five weak areas. The elevator overlapped MENU, the high shot exposed a rectangular plain, the greenhouse apron was empty, the plume went behind a crane and dust was hidden below the rim. Moved the lift west, broke up the horizon and added a service trail, fitted the farm with irrigation and tanks, changed the bank and ascent curve, and raised the dust arc. [Early captures](early/).

The second comparison showed a break in the star band, glare on the apron, blank outpost pillars, a bare rear service strip and an isolated drill. Aligned the side-wall gradients, lowered specular light and bloom, ribbed the outpost, added equipment bays and connected the mine to a processing hut. The [orbit](sweep.jpg) and directed close-ups document the detailing passes before these last adjustments. The final gameplay stills and movie use a155a30. The busiest little scenes are easier to see up close than from the normal camera.

## Studio checks

Local Moon129.rbxl, one client, five bots. The real MapSwitcher and MapClient ran with a temporary local registration. No shared changes. No art uploads. The planet uses original spherical sampling and an EditableImage with a vector fallback. Source on the branch under studio/BuildMoon, MoonSky, MoonDeck, MoonEdge, MoonBase, MoonCrater, MoonRocket, MoonCrew, MoonRover and FirstDrop/Moon, MoonLife, DropLight, plus the phase memory from part 1.

- Desktop 1452 × 812 and simulated iPhone 13 landscape 844 × 390. Checked the round and first/last bay framing, six material colours, falling anvil, HUD and results. First/last framing uses a camera fixture. The slow turn and rocket camera use temporary client review cameras. No edits to gameplay cameras.
- The silent 25-second movie shortens building to eight seconds with DevMode. Reveal, countdown, impact and results run at normal speed. The Studio capture was 592 × 272, exported at 1600 × 736 for viewing. Landscape stills are enlarged too. No native 1600-pixel phone footage.
- Simulated starts in waiting, build, reveal, countdown, drop, resolution, results and reset on a separate client copy. Parked rocket at 0, reveal +106, frozen phases +361, returning +97 studs at the selected sample. Reduced reveal kept flame without the lamp. After stop, no extra descendants or part position, direction, size, colour or transparency differences above tolerance. No real second-client join or physical handset. No game console errors in the final sessions. An earlier review command used the wrong attachment path and was corrected.
- Six covered switches, 72 floors on both timed rounds, normal reveal and drop with no recording. RenderStepped intervals from one Studio pair on the same PC with a roughly 60 Hz cap. Memory is client total, including warm-up. This does not establish phone speed or steady-state map cost.

| Map | Live scenery parts | Reveal p95 | Drop p95 | Reveal / drop MB | Worst covered frame into map |
|---|---:|---:|---:|---:|---:|
| Harbour | 249 | 17.61 ms | 17.43 ms | 3225.8 / 3239.1 | 46.08 ms |
| Moon | 4848 | 17.36 ms | 17.44 ms | 3275.2 / 3284.9 | 103.04 ms |

Moon has 4832 stored parts and 16 client dust pieces. Worst frame per 1.9-second switch window in order was 81.19, 46.08, 85.05, 37.03, 103.04 and 39.02 ms. Moon day / anvil / results clock 16.42 / 16.70 / 16.42. Harbour returned to 14.00. No extra staging needed. DevMode reset, simulator restored, local registration and preview hooks removed. CheckYard 1050 before and after.

**Awaiting Ben.** Phone performance, visibility of the side events in ordinary play, low-memory fallback and networked multiplayer remain unverified. No integration or publishing.
