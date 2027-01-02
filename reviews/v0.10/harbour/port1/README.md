# The Harbour · DA-134 · Port part 1

Ben · 2 January 2027 · [Review branch at 1524ffd](https://github.com/hazvisions-netizen/Towerblockdrop/tree/1524ffdb9d6deac4de954cf125ff1ad6939fb8ab) · [Target picture](../../../../art/reference/harbour-port.jpg)

[Watch a full round with game sound](round.mp4) · 26 seconds. The clip starts at the previous result. Watch the bow during building, then the bridge pass above the roofs after early READY. The ship has cleared the channel before the anvil falls.

![The original harbour on the left and the port on the right, with the same crowd, outer bay and reveal cameras](comparison.jpg)

Top to bottom, the crowd, bay 1, bay 6 and reveal. The yellow cranes, slab, numbered bays and spectator platform are unchanged. The eight original island groups sit outside the shipping lane. Cargo hoists, trucks and gulls move around the channel. The tugs' water arches and rainbow are easiest to see between the towers.

## Gallery

| View | 844 × 390 landscape | 1920 × 1080 |
|---|---|---|
| Crowd without HUD | [Wide view](crowd.jpg) | [Wide view](desktop-crowd.jpg) |
| Building | [Player](build.jpg) · [Bay 1](left.jpg) · [Bay 6](right.jpg) | [Player](desktop-build.jpg) · [Bay 1](desktop-left.jpg) · [Bay 6](desktop-right.jpg) |
| Reveal | [Ship and anvil](reveal.jpg) | [Ship and anvil](desktop-reveal.jpg) |
| Countdown | [Beacon and cranes](countdown.jpg) | [Beacon and cranes](desktop-countdown.jpg) |
| Drop | [Clear channel and impact](drop.jpg) | [Clear channel and impact](desktop-drop.jpg) |
| Results | [Daylight returns](results.jpg) | [Daylight returns](desktop-results.jpg) |

![Pier 6 forklift with raised cargo, coil of rope, drums, quay ladders and striped paint](pier.jpg)
![Dock edge at bay 6 with tyres, floats, ladder, tools and crab](dock.jpg)

The fixed crowd and outer bay studies use matching camera positions in Play. The two close-ups use inspection cameras. The player view, reveal, countdown, drop, results and recording use the game cameras. Studio scales the phone captures to its preview window.

## Local tests

- One Studio client plus five DevMode bots in a separate place. Each tower had eight floors at reveal. The six materials were represented across the stacks. The cards and ANVIL heading stayed clear. Select stills use extended phases. The recorded round ran at normal speed with scripted building input.
- In the recording the carrier moved from x 246 at build to 229 at early READY, −32 at countdown and −528 at drop. No reverse steps. The horn loaded and played. The MP4 has stereo game audio.
- A 100-frame sample in the phone simulator with six full towers gave **26.6 ms median, 33.7 ms p95**. Studio reported 2,889 MB total, including the rest of the game. This is a single sample before switching, with the captured daylight. No detail was removed for frame time.
- The first switch test found that the return was brighter than the initial visit. HarbourLife now uses the same daylight as DropClient at startup. Phone evidence from 0014914 shows that initial light. Desktop evidence is from 1524ffd.
- Route fixture using the client equation and a simulated 60 Hz clock. READY at each whole second from 0 through 15 retained the current bow position at reveal and moved continuously left. All 5,760 cold entries across reveal and countdown continued left on their next step. A new viewer without the original READY time starts on the scheduled curve. Any difference from an early starter converges within the first 1.94 seconds of reveal.
- Real Studio map switches via DevMode, from Harbour to each of Rooftop, Moon, Everest and Underwater and back. All eight changes finished with the cover down. Each destination had one scenery set and no HarbourFX or port sky. Each return restored the same 16 lighting properties, sky faces, sun and star settings, effect enablement, atmosphere, clouds, water properties and one HarbourFX folder.
- CheckYard in Edit counted 11,613 Harbour parts and 12,414 yard parts, including the same six pads, six hooks, slab and 40 crowd parts. The original 249-part set is stored separately in this local file. All 61 local source and editor buffers matched the branch. No new console errors observed. DevMode reset, play stopped and device simulation restored to default.

## Scope and open checks

Only the port branch contains the [local builder](https://github.com/hazvisions-netizen/Towerblockdrop/blob/1524ffd/studio/BuildHarbourPort.luau), [HarbourLife](https://github.com/hazvisions-netizen/Towerblockdrop/blob/1524ffd/src/ReplicatedStorage/FirstDrop/HarbourLife.luau) and updated [Maps entry](https://github.com/hazvisions-netizen/Towerblockdrop/blob/1524ffd/src/ReplicatedStorage/FirstDrop/Maps.luau). The existing Harbour stays first and enabled. [Original sky and water art, generator and horn credit](https://github.com/hazvisions-netizen/Towerblockdrop/tree/3845a45/art/harbour) remain on the untouched lagoon branch.

The far quays and skyline are rough. The forklift corner sets the detail target. No physical phone, second client, genuine late join or live server testing. DA-166 tracks arrivals and device performance. Await Ben's visual approval before part 2. No Team Create changes or publication.
