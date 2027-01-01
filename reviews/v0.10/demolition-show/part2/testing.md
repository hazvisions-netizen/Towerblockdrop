# DA-143 · Part 2 checks

1 January 2027 · Ben · disconnected local place, PlaceId 0 · source afb6a42. One Studio Play client, five DevMode bots. Bots have towers and scores but no characters. No Team Create, integration, publishing or purchase changes.

| Test and expected outcome | Actual result | Status |
| --- | --- | --- |
| At least six complete drops with six full towers. Live rows must match the server. | Eight consecutive standard rounds with eight floors in every bay. Map, object and lineups chosen in DevMode. See trace below. Extended building time for staging, normal reveal, countdown, drop and four-second results. The clips show the extended timer when the next build opens. | PASS |
| Results distinguish winners, ties, loss, wipeout and spectator. No false health near miss. | Confirmed snapshots produced each case. A 6/545 versus 6/564 loss showed less health. The [equal-health layout check](cost-only.jpg) suppressed that line. No reward row when spectating. [Level up](level-up.jpg) counted +32 then showed level 2. | PASS |
| Four seconds, no overlaps from game panels. | Readable by 1.5 s in reviewed normal-speed rounds. The existing first-play tutorial can obscure the list. [Example](tutorial-overlay.jpg) for Haz. No camera changes, so a character or bay on the far left can still sit behind controls. | PARTIAL |
| Rapid Reset then Steel should work without displaying an unconfirmed refund. | 150 ms inbound and outbound, about 303 ms measured round trip. Six bricks, 0 credits. Simulated touches 28 ms each with a short gap. Display still 0 immediately after the taps, then 76 and 1/6 after confirmation. All six network settings restored to 0. | PASS |
| Build, reveal, impact and map switch. | Normal build, special mode, full limit, locked materials, bright and dark maps. [Reduced reveal](calm-reveal.jpg), [impact](calm-drop.jpg) and results checked. Map recording shows Moon to Everest. Existing arrival check, fade durations and timeout retained. | PASS |
| Gear and scores must close outside their phase. | Mouse opened and closed both during build. An isolated client snapshot test exercised WAITING, BUILDING, OBJECT_REVEAL, COUNTDOWN, DROP, RESOLUTION, RESULTS and RESET. Both available in active build, scores also while watching a build. Both hidden elsewhere. Gear locks, equip state and daily progress checked visually. No purchase or live claim tested. | PASS for UI |
| Joining, watching and hints. | Pressed Play after bots began. Saw countdown and spectator results before joining the next build. Tested hint replay and dismissal, Tip folding and the name of the prior object. Opening, held READY and long watch labels used local HUD fixtures because bots immediately ready. | PARTIAL, no second client |
| Input and audio. | Touch and mouse worked. Wood accepted selection focus. No gamepad connected. Injected ButtonA reported Keyboard. All three MP4s have AAC sound, verified with ffmpeg. No hardware audio mix test. | PARTIAL |
| Clean finish. | Corrected an early nil Style reference in Collection. Final Play log showed analytics events only. DevMode reset, simulation off, Edit parity on all 13 changed scripts. CheckYard OK, 1050 yard parts, six pads and hooks, all five scenery counts correct. Saved disconnected copy and verified its duplicate. | PASS |

## Six-bay run

All lines started at eight floors per bay. Values are surviving floors / remaining HP / rank from DropDev state. The final short caption, wipeout dash and level-up hold were retested separately.

| Round | Set | Local | Best opponent | Outcome |
| --- | --- | --- | --- | --- |
| 2 | Harbour | 6/545/1 | 5/427/2 | win |
| 3 | Rooftop | 5/427/2 | 6/545/1 | one floor |
| 4 | Moon | 6/545/1 | 6/545/1 | two share first |
| 5 | Everest | 6/545/1 | 6/545/1 | three share first |
| 6 | Underwater | 6/545/2 | 6/564/1 | health |
| 7 | Harbour | 0/0/1 | 0/0/1 | nobody survived, no winner |
| 8 | Harbour | 6/545/1 | 5/427/2 | win |
| 9 | Rooftop | 4/309/5 | 6/545/1 | fifth below top three |

## Size checks

Simulated landscape in both directions, plus desktop. Local render fixtures used a 20-character name, 9990 credits and level 100. They show synthetic values over a live scene. The simulator’s safe viewport excludes device margins. No physical phone, console or genuine multiplayer coverage. DA-149 remains open.

| Target | Views |
| --- | --- |
| 667 × 375 | [Left](phone-small.jpg) · [Right](miniR-Deck.jpg) · [Four rows](phone-small-result.jpg) |
| 844 × 390 | [Left](four-digits.jpg) · [Right](regularR-Deck.jpg) · [Long name](regularR-Max.jpg) |
| 932 × 430 | [Left](large-left.jpg) · [Right](large-right.jpg) · Resolution override on iPhone 13. Also checked the 926 × 428 preset. |
| 1180 × 820 | [Left](tablet-Deck.jpg) · [Right](tabletR-Deck.jpg) · [Results](tablet-Max.jpg) |
| 1920 × 1080 | [Deck](desktop-Deck.jpg) · [Results](desktop-Max.jpg) |

The code changes are confined to Style, UIKit, HUD, Collection, Crowd, Hints, Impact, ImpactWords, Standings, YardDetail, MapClient cover, OneMove and StatCard. Floor numbers retain their existing font. Server, camera, map definitions, economy and Haz’s menu sources are unchanged.
