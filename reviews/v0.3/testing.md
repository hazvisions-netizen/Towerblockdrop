# DA-035 · Test evidence

Ben · 2026-12-30 · Windows Studio · disposable Place1, place ID 0. Restored 13 main scripts at d5ae489 and BuildYard (576 descendants), captured the baseline, then loaded the five presentation files from d2e6d8a. Used Haz's DropDev for forced objects, bots and accelerated setup. Measured rounds used normal phase timing. Speed, object, bots and simulator restored. Temporary multiplayer probes removed.

## Two local Studio clients · no bots

[Event trace](ben-two-client.json) · StudioTestService, round 2. Both clients observed one shared anvil reveal, the same countdown and drop timestamp, and a 15-stud gap over both roofs. First observed contact was 1.188–1.193 s after release. Both roofs projected on screen. **Pass** for synchronisation and visibility in these views.

Client 1 built two wood, client 2 three steel. Expected 0 and 2 floors. Both reported 0 and 2. Client 1 switched to Player2 after collapse while client 2 watched the arena. Both named Player2 with two floors. The loser saw zero floors without rank and earned zero wins. Player2 received one. **Pass**. The probe used the camera module directly. The video shows an actual Next button click against bots.

## Solo client with three bots

Stacks listed bottom first. Compared to the [V0.2 damage fixtures](../v0.2/fixtures.json). The footprint is fixed, so the sofa case tests broad contact on the normal deck.

| Round / check | Expected | Observed | Status |
| --- | --- | --- | --- |
| 5 · ball, steel/rubber/wood/brick/wood/wood | 3 of 6 | 3, still standing, #2 | Pass |
| 7 · sofa, concrete/wood/brick/rubber/concrete/wood/wood | 5 of 7 | 5, win and next timer | Pass |
| 10 · anvil, three steel | 2 of 3 | 2, tied with Bot1, both named | Pass |
| 12 · anvil, eight wood | 0, can watch winner | 0, no rank, switched to Bot1, next build | Pass |
| 10 · low motion and mute | Stable overview, return home | Motion low, sound 0%, arena then own steel tower, restored full and 65% | Pass |
| 12 · recording | Build through results with audio | 24.13 s H.264, stereo AAC, peak −8.4 dB after +5 dB clip gain | Pass |
| iPhone 17 Pro simulation | Readable portrait and landscape | Portrait reveal, contact and results visible. Landscape controls and countdown fit | Visual pass only |

[Round trace](ben-rounds.json) records build, round, residual accents and competitors. Result rows contain round, object, own survivors, peak accents, mean FPS, frames over 50 ms, residual accents and HUD strings. Ignore accelerated setup rounds for animation measurements. Rounds 5, 7, 10 and 12 peaked at 19, 16, 16 and 10 additional cosmetic parts respectively against a 48 cap. All four averaged 60 FPS with no sampled frame over 50 ms and zero accents at results. Subsequent builds started clear. No client script errors observed.

## Limitations

No scoring or reset regression observed in these cases. The initial main reveal hid the tall tower's anvil. The candidate clears the header. Phone emulation left little room under the settings and simulated mouse clicks did not toggle them. Desktop clicks worked. Verify on hardware including long names, large ties and low graphics. No six-client load, live network, independent audio mix or combined Haz prototype test. The desktop recording uses Studio bots. The simulation does not establish phone performance.
