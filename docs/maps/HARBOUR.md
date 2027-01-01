# Harbour rebuild: map plan (DA-134)

Look chosen by Ben on 2027-01-01: the tropical coast, with the giant ship passing sideways close behind the towers. Pictures: [the coast and the arch](../../art/reference/harbour-approved-arch.jpg) and [the ship's pass](../../art/reference/harbour-approved-pass.jpg). Planned by Claude with ChatGPT. Must also pass the [living worlds standard](LIVING_WORLDS.md). Numbers marked "start" are starting points to adjust in Studio.

**The idea: the floating dock in paradise.** A busy little building dock floats in a turquoise lagoon between green cliffs and waterfalls. Then a container ship as big as a street comes through a giant rock arch.

**The biggest mistakes to avoid:** flat plastic water, a small toy ship, and a coast that is only a few lumps with trees on top. The pictures show the style and richness. Blocky, chunky Roblox shapes are right, a bare version is not.

## Colour

| What | Colour |
|---|---|
| Water | Pale turquoise over sand near the dock and beaches, rich teal further out, deep blue at the horizon. White foam |
| Behind the towers | Rubber is turquoise and Steel is light blue, so the water straight behind the towers is the darker teal to blue |
| Cliffs and arch | Warm grey and sand stone, violet-blue shade, bright green plants on top and hanging down |
| Houses | Yellow, coral, mint and blue with warm roofs, on wooden stilts |
| Ship | Navy hull, red below, white bridge, containers in many colours |
| Sky | Clear midday blue, soft white clouds, light haze far away. Brighter and warmer than Everest |

**Readable towers come first.** All six materials must stand out in the crowd view, the building view and the drop.

## Water and floating dock

- Real moving water: waves, clear colour change from shallow to deep, foam at the dock, rocks and beaches, sun glitter. Compare Roblox terrain water with a moving surface made of parts or meshes once, early, in the real cameras, and pick by looks. Terrain is shared by all maps: if it is used, the harbour must bring it in and take it away completely, also when starting fails.
- The new map brings its own sea. The old `Harbor` part and the `Baseplate` stay with the switcher, unchanged, and the harbour's entry in `Maps` gets `sea=false` at release.
- **The dock never moves.** Pads, towers, cranes, crowd platform and the slab (164 x 82, top at y 4, sea now at about y 0.4) stay perfectly still. The water rises and falls against it. Tyres, orange floats, ropes, buoys and small boats around the edge bob at slightly different times.
- Water never comes over the slab or into a pad. No camera sway.

## What the camera sees

Same cameras as every map. Design for a landscape phone, 844x390, first.

- **Crowd view** (arena, reveal, countdown): almost at eye level, very wide. Cliffs with waterfalls at the left, the rock arch behind and a little right of the middle, beach houses at the right.
- **Close view** (building and drop): looks down over the edge of the dock. The water right behind and beside the dock fills most of the background, so it needs its own detail: sand, reef, fish shadows, foam, small boats. The foot of the arch and the coast show at the top.
- **Results:** wide, from the front. The coast is complete on both sides.
- Keep big things clear of the buttons. The object's name is top centre, its card on the right and MENU top left.
- Nothing in front of the yard (z above 38) may rise above y 4.

## Layers

| Layer | Where (start) | What goes there |
|---|---|---|
| Deck | On the slab, outside pads and crowd platform, low | Tool boxes, coffee cups, coiled ropes, wet footprints, a crab stealing a sandwich, painted lines, puddles |
| Dock edge | Around the slab, mostly below y 4 | Tyres, orange floats, ropes, ladders, foam, a tied rubber boat, mooring posts with gulls |
| Near water | Up to about 120 studs | Sand bank and reef seen through clear water, buoys, fishing boat, jet ski, turtle and fish shadows |
| Left: waterfall cliffs | x beyond -130, z behind -60 | Steep green cliffs, two big waterfalls with mist, a rope bridge, a cave, a small boat below |
| Right: beach village | x beyond 130, z behind -50 | Houses on stilts, pier, palm trees, umbrellas, a beach bar, a zip line, a lighthouse |
| Arch | 260 to 400 studs behind the yard | One huge natural arch with hanging plants. The one great landmark |
| Far | Around and above | Layered green islands fading in haze, soft drifting clouds, own sky without seams |

## Movement

- **Always:** waves, foam, waterfalls with mist, palm trees bending, bobbing floats and boats, drifting clouds, gulls circling, flags and washing lines.
- **Small surprises:** one per build, starting about 3 seconds in and lasting about 5, the same for all players on a server. Visible from the building camera.
  1. A dolphin jumps over a buoy, and its calf tries the same.
  2. A pelican lands on a mooring post, and a fish jumps out of its beak.
  3. A water-skier passes, pulled by a speedboat, and waves at us.
  4. A crab steals a worker's sandwich and runs along the dock edge.
  5. A fisher pulls up a boot, then a huge fish pulls the fisher in.
  6. An inflatable flamingo drifts by with a sleeping tourist on it.
- **Rare: the ghost ship.** About one build in twelve, a small, friendly, glowing ghost ship sails through the arch, lights up the mist around it and is gone. Never announced. The container ship comes later that round.
- **Signature moment, the ship.** It tells one story in every round:
  1. **Building:** the ship comes slowly towards us through the arch, far away. Two tugboats go out to meet it.
  2. **Reveal:** the cut to the crowd view hides the turn. The ship is now sideways, close behind the towers, its bow already past several of them. It is gigantic: a wall of hull and containers behind all six towers. The horn sounds deep and long, gulls scatter, tugboats spray arches of water with a rainbow, and a big wave runs along the dock edge.
  3. **Countdown:** the stern slides away to the left, behind the waterfall cliffs. Before the drop begins nothing is left behind a tower. This slow exit during the countdown is allowed for the harbour only, because a ship this size cannot leave majestically in 3 seconds.
  4. **Results:** its wake still rolls by and the floats bob harder.
  Start: 300 to 340 studs long, about 100 studs behind the yard, containers higher than a full tower. At its peak it covers at least half the width of a phone screen. It must never look rushed: shorten the route before raising the speed. The building phase can end early when everyone is ready, so the pass always starts from the reveal, never from the building clock. Spectators and late joiners are already in the crowd view then and see no cut: for them the far ship must slip behind rocks, mist or spray first. Nobody may ever see it jump.
- Nothing passes behind or in front of a tower during the drop.
- The hull is dark enough for towers and the falling object's name to stand out. No bright containers right behind the name banner.

## Fish cam (DA-141)

The live camera for this map: under water, looking up at the dock, its floats and ropes against the sun. A round, curious fish swims up, looks into the lens and bumps into it. Two seconds, then the reveal. Needs a finished underside of the dock and a clear underwater look for those two seconds only. Spare idea: ship cam from the bow, coming through the arch towards the dock.

Build the spot and a test clip with this map. The shared camera player and the LIVE badge are DA-141.

## Light

- Midday sun from high at the front left, crisp shadows on the dock, soft or none far away.
- In the drop the bay goes deep evening blue, the village lights, lighthouse and dock lamps glow, and the towers stay warm. Keep the impact flash.
- The map puts sky, haze, water and every light value back when it stops, also when starting it fails.

## Learned from the other four maps

- Detail before speed. Build it rich, measure once at the end.
- Judge the signature moment on 844x390 with six full towers from the first test. It was too small at first on Everest, and the dark whale melted into dark water.
- One giant landmark beats several equal ones: here the arch.
- Large, calm surfaces with clear edges. No patchwork of triangles, no spiky heaps, no bare plain blocks at the sides.
- No row of the same house, palm or rock. Round things in a group quickly look like balloons.
- Shows belong to the world, not to the camera: they stay in place when a player turns around.
- Choose surprises from the round number and the server's JobId.
- Everything that travels moves every frame.
- One real skybox, no EditableImage, our own uploaded pictures.

## Build order

1. **Look and stars:** water, light, rough shapes of every layer, finished ship, arch and tugboats, one finished dock corner, the ship's pass. **Stop for Ben's OK.**
2. **Full detail:** all layers, all surprises, the ghost ship, the fish cam spot.
3. Fix list, replace the old harbour, private publish, phone check. Ben's yes is enough.

**Safety.** Until Ben approves the release, the new map is a separate set named `HarbourNew`, listed in `Maps` but not enabled, next to the untouched `Harbour`. At release the old set goes to the store under its own name and is never deleted. The harbour is the map the game starts on and falls back to, and `MapSwitcher`, `CheckYard`, the map viewer and the yard backup all know it by name, so the swap is its own small, tested step. Scenery shared by all maps, such as the back row of containers, railings, cranes and crowd platform, is not part of this job.

## Rules

Only original or properly licensed models, sounds, signs and pictures. No real shipping company names or logos. Pads, tower heights, damage, crowd platform and cameras stay exactly the same.
