# Underwater ruins: map plan (DA-131)

Mood approved by Ben on 2026-12-30 from [the mockup](../../art/reference/map-mockups.jpg), bottom right picture. Giant whale and whale cam chosen by Ben on 2026-12-31. Planned by Claude with ChatGPT. Must also pass the [living worlds standard](LIVING_WORLDS.md). Numbers marked "start" are starting points to adjust in Studio.

**The idea: the Sunken Kingdom.** You are building towers on the main square of a lost golden city at the bottom of the sea. Coral has grown over its temples and statues, some of its old lights still glow, and its biggest neighbour is a friendly whale.

**The biggest mistake to avoid:** everything the same murky turquoise. The water is clear, the ruins are warm gold and the coral is bright. Not our usual yard with a blue filter.

## Colour

| What | Colour |
|---|---|
| Open water behind the towers | Deep royal blue to indigo. Never turquoise there: Rubber is turquoise and Steel is light blue |
| Water high up | Bright aqua with a glowing surface and sunbeams |
| Ruins | Warm sand and gold stone, with violet-blue shade |
| Coral and plants | Pink, orange, purple and yellow. Green only as an accent |
| Old city lights | Soft gold and mint glow in doorways, bowls and carved lines |
| Whale | Dark navy back, cream grooved belly, a few light spots |

**Readable towers come first.** All six materials must stand out clearly in the crowd view, the building view and the drop.

## How it feels like water, without real water

- No terrain water and no big see-through layers in front of or around the towers. They are slow, and they make everything murky.
- Haze that turns far things blue, sunbeams from above, light patterns moving over the stone and sand, small bubbles, floating specks and slow, swaying movement.
- A bright, moving water surface high above, seen from below, with the sun behind it.
- Everything sways a little later the higher it is, so plants bend like plants and not like boards.

## What the camera sees

Same cameras as every map. Design for a landscape phone, 844x390, first.

- **Crowd view** (arena, reveal, countdown, results): almost at eye level. The great temple and a broken arch frame the towers, giant statues stand at the sides, sunbeams fall between them. Behind the towers there is open, deep water: the whale's stage.
- **Close view** (building and drop): looks down about 20 degrees, over the edge of the square, into the sunken streets: roofs, stairs, columns, coral gardens, a shipwreck and glowing doorways far below. With six full towers this must still be visible in the gaps and at the sides.
- Keep big things clear of the buttons. The object's name is top centre, its card on the right and MENU top left.
- Nothing in front of the yard (z above 38) may rise above y 4.

## Layers

| Layer | Where (start) | What goes there |
|---|---|---|
| Square | On the slab, outside pads and crowd platform, low | Sand drifts, mosaic tiles, shells, starfish, small corals, broken pots, coins, crab tracks |
| Square edge | x beyond 82 and z behind -41 | Broken stairs and columns, coral growing over the edge, sea fans, bubbling cracks |
| Coral garden, left | x -90 to -200 | Big coral shapes, a giant clam, tall kelp, a fallen statue's hand or head |
| Harbour of the lost city, right | x 90 to 200 | A wooden shipwreck with a hole in its side, anchor, treasure, a small yellow research submarine with warm lights |
| Sunken streets | Behind and below, down to about y -150 | Roofs, arches, stairs, columns, glowing doorways, fish swimming through the streets |
| Temple and statues | 150 to 400 studs away, at the sides | The great temple, two giant statues, a line of broken arches |
| Deep and surface | Around and above | Blue shapes of far ruins, sunbeams, light surface, own sky without seams |

## Movement

- **Always:** light patterns, sunbeams, kelp and sea fans swaying, schools of fish turning together, bubbles from cracks, jellyfish drifting far away, coral polyps opening, the submarine hovering.
- **Small surprises:** one per build, starting about 3 seconds in and lasting about 5, the same for all players on a server. Visible from the building camera, in colours that stand out from their background.
  1. A sea turtle glides past with a baby turtle riding on its shell.
  2. A treasure chest opens by itself, gold glows, and a burst of bubbles scares a fish.
  3. A hermit crab walks by with a diving helmet as its house.
  4. A diver takes a photo of a pufferfish. The flash makes it blow up like a ball.
  5. Jellyfish light up one after another like a string of lamps.
  6. A manta ray loops and a school of fish copies it.
- **Rare: the colossal octopus.** About one build in twelve, instead of a normal surprise, huge arms unfold from the temple. The octopus peeks out, sneaks a treasure chest away, sees us looking and slips back inside. Never announced. Sucker marks on the stone and a trail of coins are the only hint.
- **Signature moment, the whale** at the reveal. Friendly and calm, never an attack:
  1. 0.0 s: its huge head and the front of its body are already in view at the left, behind the towers. A deep call starts, fish scatter.
  2. 0.6 to 1.8 s: it swims on a gentle diagonal behind the towers, away from us. Its eye passes through a gap and looks at us. The body fills the gaps between the towers.
  3. 1.8 s: one slow beat of the giant tail sends a wave of bubbles over the ruins and bends the kelp.
  4. By 2.7 s: the tail has disappeared behind the ruins into the deep blue. Nothing is left behind the towers before the countdown.
  Start: 220 to 300 studs long, about 120 studs behind the yard. At its peak it covers at least half the width of the screen on a phone. It bends along its whole body and never slides like a stiff model. It must feel majestic, never rushed (ChatGPT): shorten the distance, do not raise the speed.
- At the results the fish come back and golden light sparkles down.
- During the countdown and the drop nothing passes behind or in front of a tower.
- Looks only: no swimming, floating or slower falling. Gameplay stays exactly the same.

## Whale cam (DA-141)

Ben's wish, 2026-12-31. The live camera for this map.

- The camera rides beside the whale's eye, just behind its head. We see its cheek and eye large on one side, the kelp streets glide by below, and the lit towers of the square come closer ahead.
- Two seconds, then it cuts back to the crowd view and **the same whale** arrives behind the towers. The two shots tell one story, so the route must line up: end of whale cam is just before 0.0 s of the reveal.
- In rounds without a live camera the whale simply does its normal pass.
- The whale's eye blinks and looks at the lens once.
- For the map job: build the route, the camera spot and a test clip. The shared camera player and the LIVE badge are DA-141.

## Light

- One main direction from above at the side: sunbeams and soft patterns on the stone, clear shadows under the towers.
- Neutral, warm light on the yard itself, so the six materials keep their real colours. Blue only fills the shade and the distance.
- In the drop the water around goes dark blue, the city's old lights glow brighter and the towers stay warm. Keep the impact flash.
- The map puts sky, haze and every light value back when it stops, also when starting it fails.

## Learned from Skyscraper, Moon and Everest

- Detail before speed. Build it rich, measure once at the end.
- The signature moment was too small at first on Everest. Judge it on 844x390 with six full towers from the first test.
- One giant thing that stands out beats several equal ones: here the great temple.
- Large, calm surfaces with clear edges. No patchwork of small triangles, no heaps of spiky rocks.
- Round things in a group quickly look like balloons. Vary size and shape, and break up the outline.
- Surprises need colours that stand out from what is behind them.
- Choose surprises from the round number and the server's JobId, so every server is different and the rare one can really appear.
- Everything that travels moves every frame.
- Give the set its expected part count, so the map script only starts when all parts have arrived.
- One real skybox, no EditableImage, our own uploaded pictures.

## Build order

1. **Look and stars:** light, water feeling, rough shapes of every layer, finished whale, turtle, octopus and diver, one finished corner, the whale's pass and the whale cam test. **Stop for Ben's OK.**
2. **Full detail:** all layers, all surprises, the octopus's moment.
3. Fix list, put into the game, private publish, phone check. Ben's yes is enough.

Set name `Scenery.Underwater`, original in `ServerStorage.SceneryStore.Underwater`. Other sets are hidden on this map, never deleted. The harbour's sea is off.

## Rules

Only original or properly licensed models, sounds, signs and pictures. No characters, names or buildings from films or games. No real religious symbols on temples and statues. Nothing about drowning, and no bones. Pads, tower heights, damage, crowd platform and cameras stay exactly the same.

## Part 1 review (1 January 2027)

Reviewed by Claude from the pictures, both clips and the code on 96cbe29. Not played by Claude. ChatGPT: pass, 6.5 out of 10. Gemini: pass only after fixing the whale first. Result: good base, go on to part 2, whale first.

**Keep:** the colours, the water surface, the size of the whale, the turtle, diver, octopus face and crab, and how clear the materials are.

**Fix first in part 2, in this order:**
1. The whale is navy on royal blue and melts away behind six towers. It needs a rim of light, brighter water behind it, a slightly higher route and a tail beat beside the object's name. It fades to see-through at the end instead of swimming out of sight. Up close its colour borders are jagged.
2. Whale cam: when it blinks, the whole eye turns see-through. The eye fills too much of the picture, and at the right the city ends in a straight edge.
3. The temple does not read as golden or great. In the crowd view it is a purple wall and MENU covers its crown.
4. Smooth purple balls instead of reef, a clam that looks like spikes around an egg, kelp made of ovals, bead-like octopus arms.
5. The same houses, arches and domes again and again. Large plain walls around the square.

**Not followed:** Gemini's wish for a jagged, more threatening whale and sharper mascots. Ben chose a friendly whale. Crane spacing and the results screen are shared by all maps and not part of this job.

**Still unproven:** a real phone, a second real player, and the map next to the exact current Moon scripts.

## Part 2 review (2027-01-01)

Claude checked every picture, all three clips as frames and the code at e6fb297. Not played. ChatGPT and Gemini looked at the pictures separately. All three voted to put the map in the game with a short fix list. ChatGPT 7.5/10, Gemini 7.5/10.

**Good:** the whale's light rim and cream belly make it readable, and its eye sits in the gap between the towers. The octopus with the stolen chest is the best show so far. Wreck, guardian, golden temple and turtle are strong. Restoring sky and light is sound.

**Fix before release**

1. The giant clam looks like a mirror with a ring of balls, and it is in almost every view.
2. Left side of the building view: bare purple walls, slabs that seem to float, empty blue.
3. Plain blocks with flat tops in the background.
4. The temple is gold close up but dull purple from the crowd platform.
5. Whale: back still dark behind the towers, loose smile line, stepped colour edge. It stays at this height, because higher puts the eye behind the name banner.
6. One octopus arm covers its right eye. The hermit crab is hard to read.
7. Shows are placed from the camera on every frame, so they stick to the screen when a player turns around on the crowd platform.
8. With the One Move Away card open, shows swim in front of the last towers.
9. 17,389 parts: add a console warning if a map never becomes complete, and let CheckYard compare part counts with Maps. Measure loading on a slow connection.

**Still open:** real phone, second real player.
