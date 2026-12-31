# Skyscraper • final integration test

Ben · DA-128, DA-133, DA-139 · 31 December 2026 · [Previous pass](../part2/README.md)

[Building corner](building.jpg) · [SKY 88 helmet and tail](sky88.jpg)

| Surprise | Studio close-up |
|---|---|
| [Five pigeons](pigeons.jpg) | Wings rising above the roof line |
| [Blimp](blimp.jpg) | Red tail, hanging game banner |
| [Window lift](lift.jpg) | Suspended cradle below the roof |
| [Police lights](police.jpg) | Red beacon on the service vehicle |
| [Fireworks](fireworks.jpg) | Square particles opening over the skyline |

These are Studio detail views with a free camera. I used a disposable copy of the set during Play to select cues and hold their poses. The fireworks photo repeats a 54-particle burst. Timing, framing and simultaneous events in these photos are for inspection. They do not demonstrate the natural frequency of surprises. No camera, timing or event overrides shipped.

## Performance

One Studio client, five bots, 844×390 landscape simulator. Six consecutive full-speed High Rise rounds with the same six towers and anvil. Forced alternating destinations with DevMode, using the real MapSwitcher, MapClient and NEXT MAP cover. Each value is p95 of client RenderStepped in milliseconds. Compare the median of three runs per map. Studio timings include editor overhead and do not predict hardware frame time.

| Phase | Harbour | Roof | Harbour median | Roof median |
|---|---|---|---|---|
| BUILDING | 31.66, 32.67, 31.44 | 31.95, 32.96, 32.45 | 31.66 | 32.45 |
| OBJECT_REVEAL | 32.66, 32.26, 32.27 | 34.17, 32.22, 30.91 | 32.27 | 32.22 |
| COUNTDOWN | 31.51, 32.66, 31.41 | 32.95, 30.74, 31.75 | 31.51 | 31.75 |
| DROP | 32.72, 33.23, 34.82 | 34.5, 34.5, 33.54 | 33.23 | 34.5 |
| RESULTS | 31.63, 29.58, 32.14 | 34.59, 31.67, 32.01 | 31.63 | 32.01 |

The first two diagnostic passes held the reveal and temporarily hid groups, restoring them between samples. With SKY 88 hidden the render dropped from about 312k to 301k triangles. Disabling city window text removed 13 draws. Neither changed p95 by even 1 ms against the 31.00 ms baseline. Turning off all shadows dropped 311k to 131k triangles but only 31.31 to 30.94 ms. The sky and deep geometry tests had no clear gain either. Shadows dominated triangle count. No single frame-time cause was isolated. The third pass skips below-sightline traffic transforms in crowd reveal and results, keeps time advancing and caps secondary updates at 10 Hz there. The helicopter continues every frame. All skyline layers and shadows remain.

Reveal gap was −0.05 ms, within noise, down from +3.73 ms in part 2. This is not a speed guarantee. Drop was still 1.27 ms slower. Longest frames inside MapCover.Enabled were 112.00, 100.99 and 94.79 ms to Rooftop, and 35.86, 37.72 and 44.23 ms to Harbour. Across the entire RESET interval, including time outside the cover, the worst return to Harbour was 44.36 ms. The cover masks the rebuild but not the frame hitch.

## Joining and cleanup

The three real flybys swept past x ±72 and exited 0.12, 0.12 and 0.14 s before countdown. No aircraft visible in countdown or drop. BUILDING clock returned to 14 on Harbour and 16.85 on Rooftop every time.

For simulated late entry I supplied a cached phase before starting Sunset on a copy, then stepped the regular anvil light on a selected bay. WAITING, BUILDING, early OBJECT_REVEAL, RESULTS at +1 s and RESET had 16.85 light, with the searchlight on only during reveal. COUNTDOWN, DROP and RESOLUTION gave 17.72 and the aircraft parked at y −444. After each fixture the next build returned to 16.85. Real clients joining over a network, physical phone frame time and six humans remain untested.

One earlier command-bar probe used a missing service property. Repeating it via GetService worked. The probe was separate from the measured session.

## Installation

[Merged code 20c524a](https://github.com/hazvisions-netizen/Towerblockdrop/commit/20c524a). Source and editor buffers matched main. The add-only builder requires a clean store in the shared place. Local rebuild matched part names, positions, sizes, colours and materials. In Edit, ServerStorage.SceneryStore.Rooftop has 1,964 locked anchored parts with touch, queries and collisions off. Harbour remains in DropYard.Scenery. CheckYard reported 1,050 permanent parts including 249 Harbour, 40 Crowd, six pads and six hooks before and after every shared edit. BackupYard refreshed 1,050. Regenerating RebuildYard produced the same Git blob, because the standalone rooftop is in storage.

Five extra shared Studio rounds with five bots, one client slot and DevMode speed 3. Forced Rooftop after round 2. The switcher returned automatically after round 4. A further request for Harbour kept it there. Rounds 2–6 were Harbour / Rooftop / Rooftop / Harbour / Harbour. Each logged building through results and reset with six rows. DevMode reset. No map errors. Studio denied Tutorial_v1 and Boosts_v1 GetAsync with API access off, so the shared console was not clean. Settings left unchanged. Saved Team Create version 68 and rechecked the yard.

Roblox reports PRIVATE. Maps.client is Sunset and enabled is false pending Haz’s written picture approval. No publish or access change. In Studio Play on the server, use `game.ServerStorage.DropDev:Invoke("mapnow","Rooftop")`. A live phone cannot force it. After approval, enabling and private publication, check the switch after four completed rounds in a fresh server. Watch for the initial hitch, confirm the helicopter leaves before countdown and check warm light returns after the anvil.
