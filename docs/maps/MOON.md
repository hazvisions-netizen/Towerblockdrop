# Moon base: map plan (DA-129)

Mood approved by Ben on 2026-12-30 from [the mockup](../../art/reference/map-mockups.jpg), top right picture. Planned by Claude with ChatGPT on 2026-12-31. Must also pass the [living worlds standard](LIVING_WORLDS.md). Numbers marked "start" are starting points to adjust in Studio.

**The idea:** you are building towers on the landing platform of a busy, colourful moon colony, right on the edge of a giant crater, with a huge Earth in the sky.

**The biggest mistake to avoid:** grey, dark and realistic. This is a bright toy moon, full of life, not an empty desert.

## Colour

| What | Colour |
|---|---|
| Moon ground | Light silver with soft lilac shadows, never flat grey |
| Buildings | Clean white with rounded edges |
| Vehicles, crates, warning marks | Strong orange |
| Windows, landing strips | Glowing turquoise |
| Solar panels | Electric blue |
| Earth | Bright blue and white, the biggest and most colourful thing in the sky |
| Greenhouse | Pink and green glow, one warm surprise in the cold landscape |

The towers and the falling object must still stand out most, so the area straight behind them stays calmer.

## What the camera sees

Same cameras as every map. Design for a landscape phone, 844x390, first.

- **Crowd view** (arena, reveal, countdown, results): almost at eye level, so black sky, stars, Earth, crater rim and domes fill the top half. The crater floor is hidden behind the platform edge.
- **Close view** (building and drop): looks down about 20 degrees, **straight into the giant crater**, with tiny rovers, lit roads and the rocket pad far below.
- Keep big things clear of the screen buttons. At the reveal the object's name is top centre and its card is on the right. Earth sits in the upper right, above the card. The rocket rises in the open sky between the MENU button and the name.
- Nothing in front of the yard (z above 38) may rise above y 4.

## Layers

| Layer | Where (start) | What goes there |
|---|---|---|
| Platform details | On the slab, outside pads and crowd platform, low | Metal panels, bolts, painted landing marks, cables, dust in the corners, footprints, tool boxes, oxygen tanks, a forgotten helmet |
| Platform edge | x beyond 82 and z behind -41 | Railings, landing lights, floodlights, fuel hoses, crates, a parked rover being repaired |
| Base, left | x -90 to -200 | White domes joined by tunnels, glowing windows, an airlock, the greenhouse dome with plants |
| Base, right | x 90 to 200 | Big turning dish on a control building, rows of solar panels, a small landing pad with a lander |
| Giant crater | Behind and below the platform, down to about y -150 | Stepped rock walls, winding rover roads with lights, a mining site with glowing crystals, the rocket pad |
| Far land | 300 to 900 studs away | Crater rims and mountains in different shapes, a second small base with blinking lights |
| Sky | Behind everything | Black with stars of different sizes, a faint Milky Way, and the giant Earth |

There is no air on the Moon, so no haze, clouds, wind or waving flags. Distance comes from darker, bluer colours and smaller shapes further away.

## Movement

- **Always:** Earth slowly turning, dish turning, base lights blinking, small rovers on the crater roads, one or two astronauts bouncing in slow, high jumps, one astronaut floating on a safety line beside the platform.
- **Small surprises**, every 10 to 20 seconds while building, never the same twice in a row:
  1. A rover expedition sets out, kicking up dust.
  2. An astronaut plants our own colony flag, then jumps for joy.
  3. A satellite crosses in front of Earth.
  4. An airlock opens, and an astronaut waves.
  5. A shooting star, or a small meteor that hits far away with a puff of dust.
  6. An astronaut chases a floating tool box.
- **Signature moment, the rocket launch:** while players build, the rocket stands in the crater with lights on and vapour coming off. At the reveal its engines light up, and it rises from behind the platform edge with a bright flame, a warm glow and a ring of dust spreading over the crater. It must be out of sight before the countdown starts. The reveal is only about 3 seconds, so the launch has to start at once and speed up quickly.
- Moon dust flies in clean arcs and drops straight back down. It never hangs like smoke. It looks special and is cheap to draw.
- During the countdown and the drop nothing passes behind or in front of a tower.
- **Looks only:** towers, falling objects and players keep normal gravity. Only background astronauts and props float.

## Light (with DA-119)

- One strong white sun from the side and slightly behind the camera, with long, crisp shadows.
- Soft blue light from Earth fills the shadows, so nothing turns fully black and dark towers can still be seen.
- Turquoise and orange glow from the base. In the drop the glow behind the towers gets dimmer.
- **Test first:** a black sky with stars while the sun is shining. Roblox's normal daytime sky is blue, so this needs its own sky. Any picture or model that must be uploaded to Roblox needs Ben's OK first.

## Learned from Skyscraper part 1

- **Detail before speed** (changed by Ben 2026-12-31). Build it rich first. Measure once at the end of each part, not after every step, and do not remove detail for a few milliseconds. See the speed rule in [Living worlds](LIVING_WORLDS.md).
- **Star models get real care from the start.** Ben noticed the simple helicopter at once. The rocket, rover and astronaut must look finished in part 1: 60 to 120 parts for the rocket and rover, fewer for astronauts, reused as copies.
- **No flat boxes with printed windows** near the camera.
- **No bare floor** in the crowd view.
- Star models move every frame and turn naturally. Distant things can update less often.
- Light and movement start and stop at any moment for the map switcher, and put everything back when the map goes.

## Phone limits (start)

- Up to about 2,500 parts in part 1 and 5,000 for the finished map, with most of them near the camera. Use them where people look.
- Up to 8 ms per frame slower than the harbour in Studio is fine. Ben's phone decides the rest.
- At most four real lights. No shadows far away. No thick smoke: use a few layered dust effects.
- On slow phones, cut far detail and small surprises first. Reduced motion keeps gentle movement and skips the launch glow and flashes.

## Build order

1. **Look and stars:** sky, Earth, sun, rough shapes of every layer, plus a finished rocket, rover and astronaut, and one finished corner of the platform. Pictures from the crowd, building and drop views. **Stop for Ben's OK.**
2. **Full detail:** platform and edge, base and crater, life and light, by up to three helpers at the same time.
3. Phone check, then pictures for Ben to approve. Ben's yes is enough to put the map in.

Part 1 can start in a separate Studio file once Skyscraper part 2 is approved, so its lessons can be used. The map goes into the shared place only after the map switcher (DA-118).

Set name `Scenery.Moon`, original kept in `ServerStorage.SceneryStore.Moon`. The sea part `Harbor`, the `Harbour` set and the `Baseplate` are hidden on this map, never deleted.

## Still to decide

- **Cranes:** the approved picture shows white and gold cranes. Ours are yellow and shared by all maps. Suggestion: paint them white and gold on this map only, if the map switcher can do it safely.
- **Player helmets:** a clear space helmet on every character on the crowd platform would be fun and very recognisable. Suggestion: try it after the map itself is approved.

## Rules

Only original or properly licensed models, signs and pictures. No real space agency names or logos, and no copied Roblox maps. Pads, tower heights, damage, crowd platform and cameras stay exactly the same.
