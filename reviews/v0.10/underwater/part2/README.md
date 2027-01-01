# Sunken Kingdom · DA-131 part 2

Ben · 1 January 2027 · [e6fb297](https://github.com/hazvisions-netizen/Towerblockdrop/tree/e6fb297) · Local Studio review only

**[Full round](round.mp4) · [Whale camera into reveal](whale-cam.mp4) · [The chest thief](octopus.mp4)**

![An aqua rim and a cream belly separate the whale from the water](eye.jpg)

### Six full towers on a landscape phone

- [Build](build.jpg), [first bay](bay1.jpg), [last bay](bay6.jpg) and [arena](bay0.jpg). The outer checks use View.apply with eight-floor framing over the actual six stacks.
- [Crowd](crowd.jpg), [first sight](head.jpg), [the eye in the gap](eye.jpg) and [fluke lifting](tail.jpg). The back lights move as the whale turns away and dives. [Clear countdown](countdown.jpg), [anvil drop](drop.jpg) and [confirmed winner](results.jpg).
- [Whale portrait](whale.jpg) and [whale camera](ride.jpg) look past the cheek, smile and flipper to the square. This two-second local camera test joins the normal reveal at READY. A brief build frame while READY travelled to the server was cut out. The shared player and LIVE badge remain DA-141.
- [Temple](temple.jpg), [guardian](statue.jpg), [coral garden](garden.jpg), [giant clam](clam.jpg) and [wreck](wreck.jpg). Close-ups use a free camera in Play.

### The seven shows

Three seconds into a build the round number and server JobId choose a five-second scene. One slot in twelve goes to the thief. Early READY can still cut an event short.

1. [Mother and baby](turtle.jpg) · the passenger bounces on the shell.
2. [Chest](chest.jpg) · the lid opens and bubbles startle a fish.
3. [Hermit crab](helmet.jpg) · a sideways scuttle under a brass diving helmet.
4. [Photo](photo.jpg) · a diver catches a pufferfish mid-inflation.
5. [Lamps](lamps.jpg) · the jellyfish switch on in order.
6. [Manta](manta.jpg) · the school follows the looping ray.
7. [Octopus](octopus.jpg) · the thief reaches for the chest, freezes, then retreats below the western reef.

In local Studio Play, force the disabled set once on the server with `game.ServerStorage.DropDev:Invoke("mapnow","Underwater")`. In a build with at least five seconds left, run this on the **client**. Change 7 to 1–6 for the other shows.

```lua
local set = workspace.DropYard.Scenery.Underwater
set:SetAttribute("PreviewAt", workspace:GetServerTimeNow())
set:SetAttribute("Preview", 7)
task.delay(5.1, function() set:SetAttribute("Preview", nil) end)
```

### Visual review

![Part 1 on the left and part 2 on the right, showing reveal, whale cam and building](compare.jpg)

Compared with the [mockup and Everest](../part1/compare.jpg) and [part 1](../part1/README.md).

1. The first pass exposed kelp growing through the pearl, a bare west edge, a submarine against the mast, actors facing away and the octopus behind the level badge. Moved the plants, added terraces, raised the sub, turned the cast and lowered the peek. Rechecked the outer bays and all seven stories.
2. The next pass showed a narrow whale-camera framing, flukes crossing the banner, bubbles near the lens, a hint covering the event and the ship behind the far winner. Pulled back the shot, changed the tail arc, anchored specks in the distance, gave the show a second position when the hint opens and moved the wreck outward. Rechecked the recording, desktop turn and phone results.

The busiest moment is still the fluke passing the crane and title. Part of the tail is masked. The temple reads best between MENU and the title, with the lower doors hidden by full towers. The far rear cliffs still have simple stepped tops. The stern is still close to the rightmost bay in results. The HUD, camera player and normal camera positions were left alone.

### Verification

| Check | Result in the isolated Underwater131.rbxl |
| --- | --- |
| Round loop | One Studio player and five DevMode bots. Confirmed RESULTS for rounds 2, 3 and 4 with six participants each. Included a READY after about 1.15 seconds in round 4 with ReducedMotion true. The whale call was off and the head parked by countdown. |
| Story triggers | Ran all six normal five-second previews and the octopus. Verified all actors parked afterwards. Also recorded an ordinary seeded jellyfish round with the hint panel open. Some inspection shots used extended build timers or hidden tutorial panels. |
| Cameras | Desktop 1452 × 812 and Studio iPhone 13 landscape 844 × 390. Checked both outer bays, arena, build, reveal, countdown, drop, results, whale camera and a full turn in each. Studio's inset viewport measured 749 × 388 and the captures scale to 605 × 279 or 592 × 272. Reviewed normal-speed recordings as timed frame sequences, including 8 samples per second on the whale shot. No independent first-time viewer test. |
| Transitions | DevMode mapnow to Harbour, Moon, Rooftop and Everest, returning to Underwater after each. One active set, cover cleared, clocks 14, 16.42, 16.85 and 16.42. Underwater restored 14.8 and sky 132378894176157. Verified map script parity with main, including replacing the obsolete local Moon copy. |
| Recovery | A deliberately incomplete start failed and restored sky, clouds, clock, fog end and brightness. An interrupted whale shot initially left the head visible across separate Luau contexts. Retested the shared instance timestamp with no reveal. Head parked at y −585 and call silent. No new console errors in final runs. |
| Performance | After an early sample hit 31.92 ms p95 and a foreground bubble defect was found, moved specks offshore and batched plant CFrames. One 120-frame sample per map with six full towers in landscape build. Underwater median 16.67 ms, p95 17.48 ms, 4,241 MB total client memory. Harbour 16.65 ms, 17.43 ms and 4,198 MB. Studio readings before final hint, interruption and wreck placement corrections. |
| Safety | Map disabled. Maps threshold and independent count agree at 17,389 anchored, locked, non-colliding parts. CheckYard OK at 1,050 permanent parts before and after. Reset DevMode and stopped Play and the simulator. No shared edits or publishing. |

The full round and final end bays show the outward wreck position. Earlier close-ups and whale tests illustrate the two passes. The sandbox retains the older One Move Away sentence in the recorded round. No UI files were changed. No physical phone, actual multiplayer, production JobId distribution, published asset permissions or live game tested.

### Rebuild

In a disconnected copy only, run [BuildUnderwater](https://github.com/hazvisions-netizen/Towerblockdrop/blob/e6fb297/studio/BuildUnderwater.luau) beside SeaCast, SeaGarden and SeaHarbour as sibling Studio modules. Use branch FirstDrop/Underwater and its disabled Maps entry. No new uploads. Art sources and the whale call credit are in the [part 1 review](../part1/README.md).
