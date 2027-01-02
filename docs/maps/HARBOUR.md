# Harbour upgrade: map plan (DA-134)

**Corrected on 2027-01-02.** Ben wants the harbour we already have, made much better. Not a new place. The tropical lagoon (arch, cliffs, waterfalls, beach village) was a wrong turn in Claude's plan, not in Codex's work. It stays safe on branch `ben/DA-134-harbour` and is not used in the game.

Target picture: [our harbour as a busy port](../../art/reference/harbour-port.jpg). Today: [the old view](../../reviews/v0.10/harbour/part1/old.jpg). Must also pass the [living worlds standard](LIVING_WORLDS.md). Numbers marked "start" are starting points to adjust in Studio.

**The idea:** you recognise it at once, but now it is alive. The same construction dock by the turquoise sea floats in the middle of a busy, sunny port, and every round a gigantic container ship slides past behind the towers.

## What stays

- The map is still `Harbour`, "The Harbour". Same id, same place in the list. No second harbour map.
- The yellow cranes, blue railings, red and blue containers, numbered flags, striped bays, wooden crates, bright turquoise sea and small green islands.
- Pads, tower heights, damage, crowd platform, cameras and the slab stay exactly as they are. The dock never moves.

## What comes from the lagoon branch

Moving water with depth and foam, sky and soft clouds, the finished dock edge (tyres, orange floats, ropes, ladders), the container ship with its horn, the tugboats with water arches and rainbow. Copy only these parts.

## What does not come along

Rock arch, cliffs, waterfalls, beach village, huts on stilts, palm beaches, and the dark, closed-in feeling they gave.

## What is new

| Layer | Where (start) | What goes there |
|---|---|---|
| Deck | On the slab, outside pads and crowd platform, low | Forklift, tool chests, coiled ropes, coffee cups, puddles, painted lines, hard hats, a gull stealing a sandwich |
| Near water | Up to about 120 studs | Buoys, a pilot boat, a small fishing boat, fish shadows, foam, the small green islands in better quality |
| Left quay | x beyond -130, z behind -60 | Container stacks, two tall red and white port cranes that lift containers, a warehouse, trucks, a short train |
| Right quay | x beyond 130, z behind -60 | More containers, a harbour tower, a second warehouse, parked boats, a lighthouse at the end of the breakwater |
| Middle | Behind the yard | Open water for the ship. Kept clear |
| Far | Around and above | A soft, pale city skyline, a few far cranes, a bridge, haze, drifting clouds |

**The ship is the star.** The port behind it is quieter, paler and lower. The sky stays open and bright. Biggest risk, named by ChatGPT: a background so full that the towers and the ship drown in it.

## Colour

Turquoise near the dock, deeper teal to blue behind the towers, because Rubber is turquoise and Steel light blue. Ship: navy hull, red below, white bridge, containers in many colours. Port: warm white, brick, red and white cranes, in haze further away. Clear midday sun. All six materials must stand out in the crowd view, the building view and the drop.

## Movement

- **Always:** waves, foam, bobbing floats and boats, port cranes moving containers, trucks, a train, gulls, flags, drifting clouds, the lighthouse beam.
- **Small surprises:** one per build, about 3 seconds in, lasting about 5, the same for everyone on the server.
  1. A port crane drops a container of rubber ducks, and they float past.
  2. A forklift driver chases a runaway crate along the quay.
  3. A dolphin jumps over a buoy, and its calf tries the same.
  4. A pelican lands on a post, and a fish jumps out of its beak.
  5. A fisher pulls up a boot, then a huge fish pulls the fisher in.
  6. A water-skier behind a speedboat waves at us.
- **Rare, about one build in twelve:** a small, friendly, glowing ghost ship drifts through the port.
- **Signature moment, the ship.**
  1. **Building:** the ship creeps in from the right, behind the container quay. First only its white bridge and top containers show, then the bow. Tugboats go out to meet it.
  2. **Reveal:** it slides close behind all six towers. Deep horn, gulls scatter, tugboats spray arches with a rainbow, a wave runs along the dock edge.
  3. **Countdown:** the stern leaves behind the left quay. Before the drop nothing is left behind a tower.
  4. **Results:** the wake still rolls by.
  One smooth route in full view, without a cut or jump, also for spectators and late joiners. The building phase can end early: then the ship speeds up softly from where it is. Start: 300 to 340 studs long, about 100 studs behind the yard, and clearly higher than six full towers, so it is never just hidden behind them. Shorten the route before raising the speed.
- Nothing passes behind or in front of a tower during the drop.

## Light

Midday sun from high at the front left. In the drop the bay goes deep evening blue, and port lights, cranes, lighthouse and dock lamps glow while the towers stay warm. The map puts sky, haze, water and every light value back when it stops, also when starting it fails.

## Fish cam (DA-141)

Under water, looking up at the dock and its floats against the sun. A round, curious fish bumps into the lens. Build the spot and a test clip in part 2. The shared camera player is DA-141.

## Build order

1. **Look and star:** our harbour with the good lagoon parts, rough port shapes, ship and its pass, one finished quay corner. **Stop for Ben's OK.**
2. **Full detail:** all layers, all surprises, ghost ship, fish cam spot.
3. Fix list, into the shared version, private publish, phone check.

**Safety.** Work in a local copy first. The harbour in the shared version stays as it is until Ben says yes. Then the old set goes to the store under its own backup name and is never deleted. The game starts on `Harbour` and falls back to it, and `MapSwitcher`, `CheckYard`, the map viewer and the yard backup know it by name, so this swap is its own small, tested step.

## Rules

Detail before speed. Only original or properly licensed models, sounds, signs and pictures. No real company names or logos. No row of the same house, crane or container stack. Large, calm surfaces with clear edges. Shows belong to the world, not to the camera. Everything that travels moves every frame.