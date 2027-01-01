# Everest Summit and smooth traffic

Ben · 1 January 2027 · DA-130 and DA-145 · [source cdc42da](https://github.com/hazvisions-netizen/Towerblockdrop/tree/cdc42da)

## Phone landscape

Studio iPhone 13 simulator, 844 × 390. One client with five bots. The long build timers are from DevMode. The One Move hint was hidden in Play for the seven replay pictures because it covers the pass. In normal play that hint can obscure a surprise.

[Build and tracks](build.jpg) · [Crowd](crowd.jpg) · [Ice shelf](wall.jpg) · [Rolling powder](powder.jpg) · [Late wave](late.jpg) · [Results](results.jpg) · [Reduced motion](reduced.jpg)

![Powder behind the six towers](powder.jpg)

[Wobbling ladder](Ladder.jpg) · [Flying tent](Gust.jpg) · [Sled](Sled.jpg) · [Snowball](Snowball.jpg) · [Eagle](Eagle.jpg) · [Yak](Yak.jpg) · [Yeti](Yeti.jpg)

The ridge colours are grouped, powder has a pale uneven edge, and the rock rumble loops under a fade until the wave clears. The server ID and round seed the cast. Alternating disjoint groups prevent immediate repeats. The yeti has a one-in-six chance on one randomly selected parity per server, averaging one in twelve. No frequency study on live servers. Reveal and results pictures precede the final nine background snowbank pieces.

## DA-145

[Old traffic](traffic-before.mp4) · [New traffic](traffic-after.mp4)

Same inspection camera above the road and canal in local Play, different simulator rendering scales. WorldLife advances traffic, fabric and signs every render frame including crowd shots. MoonLife advances the far paths, tram, lifts and carts on every animation update. Both keep existing reductions to small effects on slow devices. The new inspection view measured 16.72 ms median and 17.35 ms p95 across 120 frames. No physical phone benchmark.

## Map loading

MapClient uses the counts in Maps. A changed set needs a matching count update. Counts exclude client effects. The cover times out separately while the client waits for the set.

- With one part held back for ten seconds, the cover cleared, the light stayed at 14 and Powder was absent. After delivery Everest started at 16.42. Switching away during a second delay left Rooftop at 16.85.
- A deliberate missing Lift in local Play produced the expected start warning. The cover cleared and daylight and original sky returned. The test never changed the saved model.
- Local simulated 3G settings were 150/180 ms inbound/outbound delay, 70/90 ms jitter, 0.5% loss each way. Everest started, the player entered from the menu and the build worked. Settings restored to zero. No second network client joined an existing live server.
- The release adds one locked, anchored, non-colliding 10,446-part set. Harbour, Rooftop and Moon retain 249, 1,964 and 4,895 parts respectively.

## Shared place checks

The existing server draws a random different enabled map after each four finished rounds. No change to MapSwitcher or Rounds. At 8× DevMode speed, six bot rows reached results in all 17 consecutive rounds with no map command. The real client monitored map changes from the menu.

| Rounds | Map | Sky back ID | Results clock |
| --- | --- | --- | --- |
| 1–4 | Harbour | 6444884337 | 14 |
| 5–8 | Everest | 133902520272348 | 16.42 |
| 9–12 | Moon | 122231124900212 | 16.42 |
| 13–16 | Harbour | 6444884337 | 14 |
| 17 | Everest | 133902520272348 | 16.42 |

The requested fixed sequence did not occur naturally. After this run the player entered from the menu during Everest. Separate DevMode switches to Rooftop → Moon → Everest → Harbour each showed a single scenery set and cleared cover. Everest Powder appeared and then cleared. The monitored car, lunar tram and crate lift each changed pose on 29 of 30 sampled render waits including the first wait. This is a short Studio sample, not a phone measurement.

With the player in the arena, separate normal-speed anvil drops gave minimum brightness 2.12 on Rooftop, 1.89 on Moon, 1.62 on Everest and 0.74 on Harbour. Results were shortened. Harbour returned to clock 14 and brightness 2.7 in the next build. No new map errors. Studio API access was disabled, so Tutorial_v1 reads/writes and Boosts_v1 reads logged DataStore errors. No permissions were changed.

## Release handoff

Team Create **saved v76**, starting from v73. The pre-edit save returned NotNeeded. Existing Roblox version history is the full restore point, with a separate local archive of pre-change source and builders. No separate full place download. CheckYard OK before and after edits and save, 1,050 parts, or 1,049 with the sea stored. DevMode reset and Play stopped. Five runtime sources and editor buffers match main. The DraftsService list was unavailable to the Studio tool. Ben confirmed private access for Ben and Haz. Publication is manual and unverified. The release lock remains held until confirmed.

Physical phone, live join during replication, multiple real players, actual published version and phone performance remain open. Verify surprise visibility with the hint dismissed, smooth traffic, and light recovery across map swaps.
