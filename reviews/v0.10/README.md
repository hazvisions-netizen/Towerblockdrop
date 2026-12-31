# V0.10 · DA-117 · Crowd platform

Ben · 31 December 2026 · client revision 369283a · [Test results](testing.md)

[Watch the round](ben-117-round.mp4) · Build, run along the blue rail, jump, watch the drop and celebrate seven surviving floors. This is a scripted Studio run at normal drop speed with one avatar and five bot towers. The round starts with a shortened build using DevMode. The clip and pictures are from daea54a, before the final touch jump fix.

Compared with the old single-bay framing, the view now starts behind the crowd at reveal, crosses the rail before impact and returns for results. Players can move independently. Idle characters point, brace, cheer or hold their head. Confirmed winners celebrate. Reduced motion cuts directly to the close view and tones down the gestures.

| Simulated phone | What to look for |
| --- | --- |
| [Portrait reveal](screenshots/ben-117-portrait.jpg) | The crowd below the stat card and the movement stick above navigation |
| [Landscape reveal](screenshots/ben-117-landscape.jpg) | The pointing avatar and Jump clear of the card |
| [Portrait drop](screenshots/ben-117-port-drop.jpg) | Selected tower visible between controls |
| [Landscape drop](screenshots/ben-117-land-drop.jpg) | Close view clears the crowd |
| [Desktop results](screenshots/ben-117-winner.jpg) | Confirmed seven-floor winner celebrating |

Portrait trades avatar size for a view of the full rail. The existing stat card can hide right-hand bays during reveal. No changes to the card, map, platform, scoring or server timing.

Source files are [View](../../src/ReplicatedStorage/FirstDrop/View.luau), [Crowd](../../src/ReplicatedStorage/FirstDrop/Crowd.luau) and [DropClient](../../src/StarterPlayer/StarterPlayerScripts/DropClient.client.luau).
