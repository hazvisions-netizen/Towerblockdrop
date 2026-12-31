# Skyscraper rooftop: map plan (DA-128)

Mood approved by Ben on 2026-12-30 from [the mockup](../../art/reference/map-mockups.jpg), top left picture. Written by Claude from the measurements in `studio/` and `View.luau` on main. Numbers marked "start" are starting points to adjust in Studio.

Must also pass the [living worlds standard](LIVING_WORLDS.md).

**The idea:** you are building towers on top of the tallest building in a huge toy city at sunset. Every view should make you feel how high up you are.

## What the camera really sees

Updated 2026-12-31 for the new crowd camera (DA-117). There are now two very different views, and the map must look great in both.

- **Crowd view** (arena, reveal, countdown, results): almost at eye level, about y 19 and z 59 on a landscape phone, very wide. The horizon is near the middle, so **sky, clouds, sunset and skyline fill the top half**. The streets are hidden behind the roof edge here. Height comes from neighbouring roofs just below us, thin clouds between them, and towers fading into haze.
- **Close view** (building and drop): looks down about 20 degrees. Here **the drop below, glowing streets and traffic** fill the space behind the tower.
- Phones will be landscape only, so design for 844x390 first. Until that is switched on, an upright phone must not show anything broken: its camera is much further back and also sees the front wall of our skyscraper.
- Nothing in front of the yard (z above 38) may rise above y 4, or it can block the crowd view.

## Stays exactly the same

Six pads, cranes, tower heights, damage, crowd platform (x -38 to 38, z 23 to 35) and cameras. The yard slab (164 x 82, top y 4) becomes the roof. Do not edit `DropYard` parts outside this set.

## Layers

| Layer | Where (start) | What goes there |
|---|---|---|
| Roof details | On the slab, outside pads and crowd platform, low | Vents, pipes, cables, puddles, roof hatches, tool boxes, paint marks, warning lights |
| Roof edge | x beyond 82 and z behind -41 | Ledge, water tanks, air conditioning units with spinning fans, antennas, neon sign frames, window cleaners' lift |
| Helipad | Own lower roof to one side, about x 110 to 150 | Painted H, landing lights, wind sock, fuel cart |
| Our skyscraper | Below the slab, y 4 down to the street | Lit windows, ledges, balconies, giant vertical sign on the front |
| Close buildings | 60 to 200 studs from the slab, tops below y 0 in front, up to about y 45 behind | Six to eight different roofs, each with its own story: pool, garden, basketball court, billboard, cafe, half-built tower with crane |
| Streets | About y -220 | Glowing road grid, crossings, car lights, parks, a river with a bridge |
| Far skyline | 300 to 900 studs behind and to the sides | Simple blocks with window lights, two or three landmark shapes of our own design, haze between the rows |

## Movement

- Always: wind in flags, cables and signs, steam from vents, thin clouds drifting below the roof, helicopter circling behind the towers, car lights along the streets, spinning fans, blinking red lights, flickering neon.
- Now and then: a blimp showing a DROP ANYTHING! banner, birds taking off.
- **Signature moment:** at the reveal the helicopter swings round and its spotlight sweeps over the towers. It must never cross in front of a tower during the drop, and never hint at who wins.
- **Feel the height** (ChatGPT's advice): the roof edge must be clearly visible behind the towers, with the streets and tiny moving cars far below it. It must not look like the old yard with buildings behind it.
- Idea to try: a very short camera pull-back over the edge when this map first appears. Not at the reveal, because the crowd view (DA-117) is used there. It must not take time from building, and is off with reduced motion.
- Movement runs on each player's device, is only for looks, and slows or stops with reduced motion.

## Light and colour (with DA-119)

Low orange sun from one side, pink to purple sky, warm haze, cool blue shadows, thousands of small yellow windows. Towers and falling objects stay the brightest, clearest things on screen. `DropClient` and `DropLight` set daylight today, so the map needs its own light settings instead of being changed on top of those.

## Needed from the map switcher (DA-118)

- **The sea is not part of the Harbour set.** It is one big part named `Harbor` directly in `DropYard`, made by `BuildYard`. The switcher must hide it on maps without sea and bring it back for the harbour, without deleting it.
- Each map brings its own light settings.
- `Scenery.Rooftop` is the set name, with its original kept in `ServerStorage.SceneryStore.Rooftop`.

## Phone limits (start)

- At most 900 parts, with most of the detail near the camera. Windows, streets and far buildings use textures or repeated meshes, not one part per window.
- No shadows on anything outside the roof. The helicopter spotlight is a cheap light beam effect without real shadows. At most four real lights. Glow comes from Neon material.
- Compare frame time and memory with the harbour on Ben's phone. If it is clearly slower, remove far detail first, never roof detail.

## Build order

1. Light, sky and rough blocks of every layer, with simple traffic and helicopter movement. Pictures from the arena, building and upright phone views. **Stop for Ben's OK.**
2. Roof, roof edge and our skyscraper in full detail.
3. City, streets and skyline.
4. Full world life and final light.
5. Phone check, then pictures for Ben to approve. Ben's yes is enough to put the map in.

Step 1 can start before DA-118 in a separate Studio file. It goes into the shared place only after DA-132 (world protection) and DA-118.

## Rules

Only original or properly licensed models, signs and pictures: no real brands, buildings or copied Roblox maps. One script, `studio/BuildRooftop.luau`, builds the set and can be run again safely. Count the yard parts before and after.
