# Everest summit: map plan (DA-130)

Mood approved by Ben on 2026-12-30 from [the mockup](../../art/reference/map-mockups.jpg), bottom left picture. Planned by Claude with ChatGPT on 2026-12-31. Must also pass the [living worlds standard](LIVING_WORLDS.md). Numbers marked "start" are starting points to adjust in Studio.

**The idea:** you are building towers on a ledge beside a dizzying cliff, in a busy, colourful climbers' camp at the top of the world, high above a sea of clouds.

**The biggest mistake to avoid:** an all-white map with grey boxes. It must feel like an adventure: high, steep, bright and full of life. Not our usual yard with snow on it.

## Colour

| What | Colour |
|---|---|
| Sky | Deep, clear blue, darker at the top. Clearly different from the harbour's soft sea sky |
| Snow in the sun | Warm cream to light gold on the peaks |
| Snow in the shade | Clear blue to violet. Never plain white next to a tower |
| Rock | Dark blue-grey and purple-brown, with snow on the ledges |
| Ice | Glowing turquoise inside the cracks |
| Camp | Orange and yellow tents, red, green and blue gear, warm lamp light |
| Flags | Strings of plain red, blue, yellow, green and white flags |

**Readable towers come first.** Straight behind the six towers there is dark rock and blue shade, never bright snow, because Concrete, Steel and the light blue towers are pale. Snow brightness stays low enough that nothing glares.

## What the camera sees

Same cameras as every map. Design for a landscape phone, 844x390, first.

- **Crowd view** (arena, reveal, countdown, results): almost at eye level. The main summit stands tall behind the towers with a ring of peaks around it, dark rock faces low down, flag lines high up and tents at both sides.
- **Close view** (building and drop): looks down about 20 degrees, over the cliff edge, into a broken icefall with ladders across deep blue cracks, climbers on ropes and a tiny base camp far below. This is where players feel the height.
- Keep big things clear of the buttons. The object's name is top centre, its card on the right and MENU top left. The avalanche face sits in the open space between MENU and the name.
- Nothing in front of the yard (z above 38) may rise above y 4.

## Layers

| Layer | Where (start) | What goes there |
|---|---|---|
| Ledge details | On the slab, outside pads and crowd platform, low | Trodden snow paths, bootprints, ice patches, planks, rope coils, oxygen bottles, ice axes, a steaming tea kettle, drying socks |
| Ledge edge | x beyond 82 and z behind -41 | Ropes and anchors, icicles hanging down, warning flags, crates, a supply winch, snow drifts, bare rock |
| Camp, left | x -90 to -200 | Orange dome tents, a big kitchen tent with steam, prayer-style flag lines without writing, sleeping yaks, a snowman |
| Climb, right | x 90 to 200 | An ice wall with climbers on ropes, hanging ladders, a small weather station with a spinning wind meter, a rope lift carrying crates |
| Icefall | Behind and below, down to about y -150 | Tall ice blocks, deep glowing cracks, ladder bridges, a marked route, tiny base camp with many coloured tents |
| Peaks | 300 to 900 studs away | At least five different mountain shapes, hanging ice, ridges, snow blowing from the tops |
| Clouds and sky | Below and behind | A soft sea of clouds with peaks standing out like islands, own sky without seams |

## Movement

- **Always:** flags rippling in the wind, light snow drifting sideways, long snow plumes from the highest peaks, tents shaking, clouds sliding slowly through the valleys, rope lift moving, climbers on the ropes, a yak breathing steam and chewing.
- **Small surprises:** one per build, starting about 3 seconds in and lasting about 5, chosen from the round number so every player sees the same one. Visible from the building camera.
  1. A roped team crosses a ladder bridge, and the last one wobbles.
  2. A gust lifts a tent, and a climber hangs on to it.
  3. A climber slides past on a sled.
  4. Two climbers have a snowball fight.
  5. A big bird circles through the valley.
  6. A yak shakes itself and covers a climber in snow.
- **Rare: the giant yeti.** About one build in twelve, instead of a normal surprise, a huge friendly yeti rises from behind a ridge, looks at the towers, waves shyly and ducks away. Same for all players. Never announced in the game. Big footprints and a tuft of fur on the ledge are the only hint.
- **Signature moment, the avalanche** at the reveal:
  1. 0.0 s: a bright crack shoots across a hanging ice shelf, on a **dark** rock face on the left.
  2. 0.3 s: the shelf breaks into a few enormous blocks that tumble.
  3. 0.8 s: a rolling powder cloud races down behind them, light on top and clearly blue below, so its shape is easy to read.
  4. 2.6 s: the cloud sinks into the valley behind the ledge. Everything is out of the way before the countdown.
  Use big solid shapes and strong direction, not thousands of particles. At the results a little fine snow sparkles down, and the shelf is back for the next round.
- During the countdown and the drop nothing passes behind or in front of a tower, and the wind drops.
- Looks only: snow and ice never make anything slippery and never touch the towers.

## Light

- One low, warm sun from the side: golden peaks, long blue shadows, crisp shadow under the towers.
- Soft blue fill, so dark towers keep their shape. Low bloom, because snow glares quickly.
- In the drop a cloud shadow covers the mountains: the background becomes deep blue, the towers stay warm and the lamps in the tents glow. Keep the impact flash.
- A light haze with distance makes the peaks look huge. The map puts sky, haze and every light value back when it stops.

## Learned from Skyscraper and Moon

- Detail before speed. Build it rich, measure once at the end.
- Star models look finished from the start, from every side.
- Use one real skybox. Separate sky walls showed seams.
- No EditableImage: it does not work by default in published games. Use our own uploaded pictures.
- Surprises start at 3 seconds, or an early READY skips them.
- Check every corner of every view for bare slabs and big flat spiky rocks. Moon still has a few of those in the building view. Use bigger, calmer, well-shaped rocks with snow caps here.
- Keep small glowing things from turning into blobs.

## Camera spot for later (DA-141)

**Climber cam:** the helmet of a climber on the ice wall, looking back over the ledge, the towers and the clouds. Only the spot and a test picture for now.

## Build order

1. **Look and stars:** light, sky, rough shapes of every layer, finished yak, climber, tent and yeti, one finished corner, and the avalanche. **Stop for Ben's OK.**
2. **Full detail:** camp, ice wall, icefall, peaks, ledge, all surprises and the yeti's moment.
3. Fix list, put into the game, private publish, phone check. Ben's yes is enough.

Set name `Scenery.Everest`, original in `ServerStorage.SceneryStore.Everest`. Other sets are hidden on this map, never deleted.

## Rules

Only original or properly licensed models, signs and pictures. No real brands or expedition names. Flags carry plain colours, no religious texts or pictures. Nothing about accidents or lost climbers. Pads, tower heights, damage, crowd platform and cameras stay exactly the same.

## Part 1 review (Claude, 2026-12-31)

Checked from the pictures, the round clip and the code on the branch. Not played by Claude.

**Passed, keep this style:** yak, climber, tent, yeti model, tea corner, flags, ice wall, deep blue sky and drop light. All travelling things move every frame. Towers in all materials stay readable.

**Fix first in part 2:**

1. The avalanche is far too small on a phone: a short crack behind a flag line, tiny blocks, and powder that looks like ordinary clouds. At least three times as big on screen.
2. No mountain stands out. Several similar cones, and the tallest hides behind the object name. One giant summit, as in the mockup.
3. Six full towers hide nearly all of the icefall in the building view. Show the height in the gaps and at the sides.
4. Flat white shards at both ledge ends, plain concrete front, straight dark wall under the ledge.
5. Sunlit snow is more grey than gold.

## Part 2 review (Claude, 2026-12-31)

Checked from the pictures, both clips and the code on the branch. Not played by Claude. **Passed: finish the list below, then put it in the game.** The summit, avalanche size, camp, ice wall, icefall, six surprises and yeti are in and work.

**Looks:**

1. The powder wall is big enough but reads as smooth blue balloons. Lumpier, whiter, ragged front.
2. The rumble ends before the snow does.
3. Summit and rock faces are cut into too many small triangles. Larger, calmer areas.
4. Orange tent, yellow sled rider and climbers get lost against the orange camp. Contrasting colours.
5. Bare concrete at bottom left in the building view.

**Code:**

6. Surprises use only the round number. With four maps of four rounds the yeti first shows in round 48, and every server has the same order. Mix in JobId.
7. The set has 10,264 parts. MapClient starts the map script after about 3 seconds even if parts are missing. Everest.start then fails on a missing model after it has changed the sky. Wait for the full count, and restore the sky when a start fails.

## Release review, 2027-01-01 (Claude)

Looked at all release pictures, both traffic clips and the code. Not played by Claude. **Passed.** Saved as v76, waiting on Ben to publish.

- Powder is now white and cream instead of blue, with a ragged edge, and stays readable. The biggest lumps on the left are still a bit smooth. Good enough, not worth another round now.
- Summit and ridges are calmer, the surprises have their own colours, the concrete corner has snow and tracks, and the yeti is a star.
- Traffic moves every frame in the code and in the clip.
- Loading waits for the full part count, and the sky is put back when a start fails.
- **Watch out:** if the parts number in Maps is higher than the real set, the map never starts moving and nothing warns about it. Whoever changes a set must update the number. To do with Underwater: a warning after about 20 seconds, and a check of the numbers in CheckYard.
- The One Move Away card can cover a surprise at the left. Its new place belongs to DA-143.
- Maps are picked at random and never twice in a row. There is no fixed Harbour, Skyscraper, Moon, Everest order.
- Still open: a real phone, a real second player joining during Everest.
