# Living worlds: the standard for every map

Asked for by Ben on 2026-12-30: every world must feel ALIVE, and the new maps must look far better than the harbour does today. Applies to DA-128 to DA-131 and to the harbour upgrade (DA-134). Written by Claude with ChatGPT's advice.

## The one rule

The world moves, the game does not. Pads, towers, cranes, falling objects, crowd platform, damage and timing stay exactly the same on every map. World movement is only for looks, runs on each player's device, and never gives away the result.

## Three layers of life

1. **Always moving:** something moves in every view, at every moment. Water, flags, steam, traffic, fish.
2. **Small events:** something new every 10 to 20 seconds, picked at random. A boat horn, birds taking off, a rover setting out.
3. **One signature moment** per map that players talk about, at the reveal.

During the drop, layers 2 and 3 pause and nothing passes in front of a tower.

| Map | Always moving | Small events | Signature moment |
|---|---|---|---|
| Harbour | Waves, bobbing floats, boats and buoys, ropes, wind socks, drifting clouds | Seagulls landing, cargo ship passing, fish jumping, boat horn | A giant cargo ship slides past behind the towers |
| Skyscraper | Wind in flags, cables and signs, traffic, steam from vents, windows switching on and off, clouds drifting below the roof | Birds, blimp, window cleaners' lift, police lights far below | Helicopter swings round and its spotlight sweeps the towers |
| Moon | Astronauts floating and bouncing, turning dish, slowly turning Earth, blinking base lights | Rover expedition leaving a dust trail, astronaut planting a flag, shooting star | Rocket launch |
| Everest | Blowing snow, prayer flags, tents flapping, clouds rolling through valleys | Climbers on ropes, eagle, small snow slide | Avalanche on a far peak |
| Underwater | Light patterns, swaying seaweed, bubbles, schools of fish | Turtle, jellyfish, diver, treasure chest opening | Giant friendly whale swims past behind the towers |

## Making the harbour float

The platform must not really move, because the towers and drops depend on it. Instead the water rises and falls against it, and floats, tyres, ropes, buoys and boats around the edge bob at slightly different times. The eye then sees a floating dock. No constant camera sway: it can make people feel sick.

## Water, sky, clouds, light and shadow

Today: the sea is one flat plastic part, the clouds are 12 white blocks, there is one daylight setting, and no sky or atmosphere is set up in our source.

**Light comes first.** Get light, sky and composition right on rough blocks before adding detail.

- **Water:** real moving waves, clear colour change from shallow to deep, foam where it meets the dock and rocks, sun glitter. Compare Roblox terrain water with a moving mesh surface on a phone and pick by looks and frame time. Terrain water is shared by the whole place, so the map switcher must be able to turn it on and off cleanly.
- **Sky:** own sky for each map with a visible sun, moon or Earth, plus haze that makes far things fade with distance.
- **Clouds:** soft and drifting, never stacked white blocks.
- **Light:** one clear main direction, warm light against cool shadows, glowing accents. Own light settings for each map. `DropLight` fades to its own dusk during the drop and back to the day values, so check that change on every map.
- **Shadows:** crisp on the pads, towers and crowd, soft or none far away. Moving shadows cost speed, so only important moving things get one. `DropClient` sets `ShadowSoftness`, which Roblox says only works with the Realistic lighting style. Check which style the place uses. It is one setting for the whole place, so Ben and Haz decide on it together.

## Better than the harbour: every map must pass

- Recognisable from one phone screenshot without a title.
- Foreground, middle and background all have detail in every camera view.
- Things have stories: a coffee cup on a tool box, not only boxes.
- Varied shapes and sizes. No obviously repeated rows, no bare flat surfaces.
- Towers and falling objects are still the first thing you see.
- Side by side with the harbour pictures, it clearly wins.

## Phone rules

Reuse effects instead of making new ones, move far things less often, use one simple animation for a group instead of one per item, and reduce life on slow phones before reducing the look of the roof or ground. Reduced motion keeps gentle movement only. Test all of it on Ben's phone.

## Speed rule: detail first

Decided by Ben on 2026-12-31. It replaces every older line that says a map may never be slower than the harbour.

- Rich detail is the goal. Small differences in milliseconds are not a reason to remove or skip anything.
- Measure once at the end of a part, with six full towers. Up to 8 ms per frame slower than the harbour in Studio is fine. Only look for savings beyond that, or when it visibly stutters.
- Save in ways nobody sees first: merge far shapes, fewer shadows on small far things, slower updates far away. Near detail goes last.
- Slow phones get a lighter version of the same map, with fewer far and tiny things. Good phones and computers get everything.
- **Smooth movement** (Ben, 2026-12-31): anything players can see travelling, such as cars, boats, trains, clouds and climbers, moves every frame. Never save time by moving it in steps. On slow phones show fewer of them instead. Only blinking lights and things too small to notice may update less often.
- A real phone test decides before launch. If it stutters there, we tune then.
