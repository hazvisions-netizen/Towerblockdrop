# Demolition Show · release check

Ben · 1 January 2027 · DA-143 and DA-137 · [source 50d406a](https://github.com/hazvisions-netizen/Towerblockdrop/commit/50d406a) · main b4842f0 · shared place 133893526452208

Team Create saved **v80**. At handoff, v78 is live and v79 and v80 are unpublished. Check private play access before publishing. Ben holds the release lock pending confirmation. No changes to access, purchases, security, gameplay rules or scenery.

[Same-size comparison with part 2](comparison.jpg) · [Win with sound](winner.mp4) · [One floor short](narrow-loss.mp4) · [Map change under latency](map-change.mp4) · [Test details](testing.md)

![Part 2 at left, release at right](comparison.jpg)

## Pictures

- [Solo win](win.jpg), [shared win](tie.jpg), [other players tied](other-tie.jpg), [one floor short](narrow.jpg), [health loss and level up](health.jpg), [fifth](fifth.jpg), [no survivors](wipeout.jpg). The gold header belongs to local wins only.
- [Build](build.jpg), [equal scores](scores.jpg), [floor swap](tip.jpg), [gear](gear.jpg), [bowling ball](reveal.jpg), [anvil](anvil.jpg). [Existing daily spin](spin.jpg) still requires scrolling.
- [Left end](left.jpg) and [right end](right.jpg) during reduced-motion results. [Latency run](latency.jpg) uses an extended result timer.
- [Small](small.jpg), [wide](wide.jpg), [tablet](tablet.jpg), [desktop](desktop.jpg) and [spectator](spectator.jpg) use layout fixtures. A leftover TIP from the underlying build appears in some fixtures only.
- Shared Studio Play shows [spectator results on Moon](shared-spectator.jpg) followed by [Harbour in bay six](shared-build.jpg). The existing tutorial remains separate.

## Handoff

UIKit and Style are on main. The latest allocation in 59aa36b assigns DA-144 and tutorial work DA-155/151 to Ben. No changes to these screens in this release. Check the phone both ways, then verify the first tutorial result, walking through results, and map transitions.

## Claude's review of the release

1 January 2027. From the report, pictures, clips and code. Not played by the reviewer.

**Verdict: accepted, ready for the private publish.** ChatGPT voted separately: 8.5/10, publish now. Gemini gave an error twice, so it has no vote here. v80 is saved, v78 is still live. Ben checks private access and publishes.

Seen in the new pictures and clips: full width rows, faint stick, gold YOU WIN! and YOU TIED!, dark NO SURVIVORS, wider READY, filled reveal band, FLOOR 7, no place numbers on equal scores. The NEXT MAP cover goes straight over the results, without an empty yard. The server announces the next map inside the existing 0.4 second gap, and no client can hold up the round.

Open points, none blocks the private publish:

1. **narrow-loss.mp4 is an old recording.** It shows the old results camera, the old "#7" text and the empty yard before the cover. Do not use it as proof. narrow.jpg is from the new version. Record the clip again in the next UI round.
2. **The results camera is too far away on phones.** All six towers fit, but they are small, with much empty water or wall below the platform, and the character is hard to find. Both voters want this improved together with the winner's crown, DA-138.
3. The old tutorial card still covers the results in the first round. That is DA-151, built with DA-155.

Not tested: a real phone (DA-149), the own tower in bay one, live multiplayer, and a connection with more than 0.4 seconds delay, where the old world could still disappear before the cover.
