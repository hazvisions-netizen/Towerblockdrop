# V0.9 · Competitive feedback

Ben · 30 December 2026 · [Client candidate 47440b35d136032f5d619ec315f36d79fa085cbe](https://github.com/hazvisions-netizen/Towerblockdrop/tree/47440b35d136032f5d619ec315f36d79fa085cbe) · [Testing](testing.md)

[Watch the 22-second sofa round with sound](ben-01-round.mp4). One Studio player faces five bots. The local tower starts with five floors, loses two and finishes third. The next build opens automatically.

## Changes since V0.8

- DA-078 adds collapsible standings with local highlighting, built and remaining floors, session wins and confirmed ranks. An asterisk identifies estimates during collapse.
- DA-082 brings the payload closer at reveal, adds a brief pause as each deck gives way and moves contact effects toward the strike. The selected rival uses the same camera treatment.
- DA-083 adds a short results animation, joint-win and podium text, and a highlighted personal record or level gain. Results keep the replay countdown and spectator controls available.
- DA-084 changes daylight, shadow softness and diffuse and specular response without extra geometry or postprocessing passes.

Source lives in `src/ReplicatedStorage/FirstDrop/{Standings,HUD,Impact,ImpactFX,Effects}.luau` and `src/StarterPlayer/StarterPlayerScripts/DropClient.client.luau`. Server scoring, models, menu, monetisation and yard geometry are unchanged by this branch.

## Gallery

| View | What to check |
| --- | --- |
| [Before](screenshots/ben-01-before.jpg) · [After](screenshots/ben-02-day.jpg) | Same camera and five materials under both lighting setups. Build timers were extended for capture. |
| [Portrait](screenshots/ben-03-phone.jpg) · [Landscape](screenshots/ben-04-land.jpg) | Simulated iPhone 17 Pro with the optional six-row board open above build controls. |
| [Build](screenshots/ben-05-build.jpg) · [Reveal](screenshots/ben-06-reveal.jpg) · [Countdown](screenshots/ben-07-count.jpg) | Local row in mint, sofa silhouette and synchronized release. |
| [Impact](screenshots/ben-08-impact.jpg) · [Results](screenshots/ben-09-final.jpg) · [Replay](screenshots/ben-10-again.jpg) | Estimated four left, confirmed three, new best and restored design. |
| [Rival](screenshots/ben-11-rival.jpg) | Bot1 selected across the six bays during the mattress countdown. |
| [Tie](screenshots/ben-12-tie.jpg) · [Wipeout](screenshots/ben-13-wipeout.jpg) | Shared first place on simulated portrait, then no ranks or win XP with zero survivors. |

## Integration pending

This is a Play-only candidate on the shared place. Haz owns DA-077 standings data, DA-079 yard, DA-080 payloads and DA-081 floors. Recheck their integrated versions and the updated menu before applying the owned client files in Team Create. Keep DA-060, DA-064 and DA-065 open for their separate acceptance requirements.
