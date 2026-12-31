# Joining the game: loading screen and solo tutorial

Asked for by Ben on 2026-12-31, worked out by Claude with ChatGPT. This page is the full assignment.

## What Ben wants

A new player should be playing within seconds. Today they land on the main menu, have to press PLAY, and then learn in a live round with other people. That is too much friction.

1. **Loading screen, 5 seconds at most.** Then the game starts, even if some scenery is still loading.
2. **New players go straight into a very quick tutorial, on their own.**
3. **Finishing or skipping it opens the main menu** we already have.
4. Suggested by Claude and ChatGPT: **returning players skip the tutorial** and go from the loading screen to the menu. Replay stays in Settings.

## Loading screen

- Shows at once, from ReplicatedFirst, and replaces the Roblox default screen. Our logo, a crane with a swinging object and a short tip. Big, bright and dramatic, in the style of the menu.
- Leaves as soon as the needed things are ready: menu, HUD, one tower's materials, the practice object and its sounds. No forced wait on a fast phone. Always gone after 5 seconds.
- Whatever is missing keeps loading behind. If the saved tutorial answer has not arrived after 5 seconds, open the menu, and do not guess that somebody is new.
- The loading picture ends after 5 seconds, but the tutorial's buttons only work once the things they need are ready. Until then, show the yard with a friendly "Getting your tower ready" line, never a dead button.
- Must not clash with the NEXT MAP cover.

## Solo tutorial, 20 to 25 seconds

| Step | What happens |
|---|---|
| 1. Build | "Tap a material to add a floor". Three taps, with a pointer. No running clock |
| 2. Reveal | A friendly practice object with its stat card, for about 2 seconds |
| 3. Drop | The real drop effects on your tower, big and loud |
| 4. Result | "You kept 2 floors! Most floors left wins." Celebrate, then the menu |

- SKIP is visible the whole time and works at once.
- It runs only on the player's own device. The server's round carries on for everyone else, and the new player is not in it, takes no bay and is not shown as a tower.
- The practice always leaves at least one floor standing, so the first moment is a win. Use a fixed tower-friendly object and reuse the existing building cards, drop and sounds. Do not copy the damage rules into a second place.
- If nobody taps for 6 seconds, the pointer gets bigger. Nothing plays for the player.
- No XP, coins or wins from the practice, so it cannot be farmed.
- Finishing and skipping both save as done, with the existing `Tut:done` signal.
- PLAY in the menu then joins the next round as it does now. The five hints of the present tutorial (DA-106) must not run a second time.

## Watch out

- **Light when joining mid-drop.** MapClient saves its base light one second after joining. Today the menu is open then, and DropLight switches itself off while `MenuOpen` is true, so the saved light is normal daylight. If a new player no longer starts in the menu, the dark drop light could be saved as the normal light and stay for the whole session. Keep the shared round's drop effects off during the practice, or save the base light before any effect runs. Test joining during COUNTDOWN and DROP. Claude found this by reading the code, not by testing it.
- The HUD, stat card, crowd camera and drop effects listen to the live round. During the practice they must follow the practice only.
- Reduced motion: no swinging, no camera shake.
- Phones are played in landscape (DA-137).

## Done when

- A new player builds a floor within 10 seconds of the first picture on a normal phone, and reaches the menu within about 40 seconds without help.
- Skip works at every step. Returning players never see the practice unless they ask for it.
- Joining works in every phase, on every map, with one player and with a full server.
- Checked in landscape at 844x390, on desktop and with a gamepad. No console errors. Real phone times written down.
- Pictures and one clip of the whole flow under `reviews/`, for Ben to look at.

## Who

Suggested owner **Haz**, because the menu, the tutorial, the saved answer and MapClient are Haz's. If HUD, View or drop effects (Ben's files) need a change, leave a note in docs/TASKS.md.
