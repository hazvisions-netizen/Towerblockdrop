# Sunken Kingdom · DA-131 part 1

Ben · 1 January 2027 · [Branch source 96cbe29](https://github.com/hazvisions-netizen/Towerblockdrop/tree/96cbe29) · Local Studio only, awaiting Ben's visual approval

[Whale cam into reveal](whale-cam.mp4) · [One full round](round.mp4) · [Comparison](compare.jpg)

![The whale looks between six full towers](eye.jpg)

### What to look for

- [Build](build.jpg), [arena](bay0.jpg), [west](bay1.jpg) and [east](bay6.jpg). The outer checks use the game's view function with a selected plot and eight-floor framing. The towers themselves are actual builds.
- [First sight](head.jpg), [eye](eye.jpg), [tail beat](tail.jpg), [clear countdown](countdown.jpg), [crowd at release](crowd.jpg), [impact](drop.jpg) and [winner](results.jpg). The whale's pass starts in view, turns away, sends bubbles at 1.8 seconds and clears by 2.7. The object banner still masks part of the tail.
- [Whale camera](ride.jpg) and [whale portrait](whale.jpg). The local test drove the same articulated whale for two seconds before READY. The clip trims the brief build frame while READY reached the server. No shared player, badge or timing change.
- [Mother and baby](turtle.jpg), [diver](dive.jpg), [octopus](octopus.jpg) and [spilled gold](corner.jpg). The peek is a staged Play pose with all eight curling arms. The full octopus scene and six build events belong to part 2.

![Top row shows the mockup and Moon. Bottom row shows Everest and the new reveal.](compare.jpg)

### Two visual passes

1. Compared against the approved mockup and Moon and Everest release shots. Softened hard light shafts, raised street silhouettes, seated the wreck in the reef, lowered the eye below the title and brought the tail arc down. Rechecked both outer bays and reveal.
2. Strengthened the temple's gold roof lights, covered the bare apron in shallow sand, added a district beside the whale route, moved the crab and pot clear of existing props, and adjusted the eye turn and tail spread. Rechecked in the simulator, on desktop and around the square. First priority next time is a more distinct temple and less repetition in the distant streets. Some of the reef still reads as large round blocks. Kelp and the stat card can obscure the small diver and sub.

### Checks

| Test | Expected | Observed |
| --- | --- | --- |
| Studio iPhone 13 landscape preset, 844 × 390 | Six towers and lettering visible | Pass for play area. Studio scales captures to 605 × 279 stills and 592 × 272 video. The 3D camera reported 749 × 388 with insets. The existing stat card covers part of the far right bay. |
| Desktop 1452 × 812 | Both ends, arena, build, reveal, countdown, drop and results | Checked in Play, plus a full camera turn. Far rear streets repeat. No visible seam across the play view. |
| One Studio client and five bots | Two consecutive rounds with six eight-floor towers | Rounds 2 and 3 both reached confirmed results and reset. All six materials appeared across the stacks. The recorded round is 6 with READY after three seconds. Long inspection timers are DevMode. Tutorial and hint panels were hidden for selected shots. |
| Transitions | One active set and correct lighting after cover | Underwater to Harbour, Moon, Rooftop and Everest and back each time. Clocks 14, 16.42, 16.85 and 16.42 respectively. Underwater restored 14.8, its own sky and Current each time. Local test file derives from the Everest sandbox and contains older Moon sky and menu scripts. This does not verify the exact v77 combination. |
| Start failure | Previous sky and clouds restored | A malformed throwaway model failed inside start. Sky and clouds matched their previous instances, clock was unchanged and Current was gone. |
| Reduced motion | Gentler movement, no whale at countdown | Six-bot smoke check. Call playing in reveal and stopped afterwards, head offstage. |
| Loading | Art and audio resolve, no new script errors | Early fetch warnings for the new bubble and the older Moon image. A diagnostic queried the audio ID as an image. Retested via Sound and emitter instances. All six image IDs and the call returned Success in a fresh Underwater run with no console errors. |
| Set and yard | Count matches Maps, yard preserved | 8,744 locked, anchored, non-colliding parts, disabled by default. CheckYard OK with 1,050 permanent parts before and after. DevMode reset, Play stopped, simulator restored. |

One 120-frame sample per map in six-tower building view. Underwater median 16.68 ms, p95 17.32 ms, total client memory 3,714 MB. Harbour median 16.41 ms, p95 17.40 ms, 3,692 MB. Studio only. No physical phone, second human client, live asset permissions or published play test.

### Reproduce

Use a disconnected local file. Place studio/BuildUnderwater.luau and studio/SeaCast.luau as sibling Studio modules, require a fresh builder and verify the returned count. Use the branch's FirstDrop/Maps and FirstDrop/Underwater modules and DevMode mapnow("Underwater"). The original images and generator are in art/underwater. Run node art/underwater/light.js to regenerate them. The call is [Pro Sound Effects, Whale Vocal Underwater](https://create.roblox.com/store/asset/9126210261) from Roblox Creator Store. No terrain water, EditableImage, gameplay changes or shared place edits.

