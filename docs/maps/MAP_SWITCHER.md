# Map switcher

## DA-150 · Edit layout and startup

Ben approved this layout on 1 January 2027. Team Create v85 reopened with all five original sets. v80 remains published. The migration used a separate lock and a verified v80 restore file. [Editing and camera buttons](MAP_VIEWER.md) · [Shared checks](../../reviews/v0.10/map-viewer/README.md).

- Harbour stays in `Workspace.DropYard.Scenery`. The other real models sit under `Workspace.MapDisplay`. The display builder measures each oriented part along X and leaves at least 180 studs between worlds. Only the yard fittings and five pairs of near and far signs are disposable.
- `Rounds` loads MapSwitcher first. Its first operation detaches the display from Workspace before any yield. GameLighting restores the stored v80 light before map selection, using code defaults if storage is damaged or absent. Studio-only properties remain unchanged. Only the detached originals are pivoted. Each has a saved `MapHome` CFrame and `DisplayX` offset. The model must match the staged transform, return within 0.01 studs of the home position declared in Maps and match the exact part count. Valid sets go to SceneryStore. Existing stored sets work without staging. A bad set is warned about and excluded, including from forced picks. Remaining edit props are discarded in the running server only.
- In Edit, install GameLighting, Maps, MapSwitcher and Rounds first. Run [SetupMapViewer](../../studio/SetupMapViewer.luau) once after preflight. Rerunning it refreshes signs and display yards, leaving existing originals in place. CheckYard accepts staged, stored and active sets. Stop on MISSING. Never save a partial layout.
- BackupYard records the permanent yard and staged offsets only. RestoreYard and RebuildYard leave other worlds alone. Keep a separate whole-place restore point for real scenery. If an original is lost, stop and use the approved recovery procedure. Never substitute a display yard for a missing map. Build replacements in an isolated copy without that set staged.
- For a new map, add a unique set, exact part count and home pivot position to Maps. Verify the offset and update the camera toolbar. Retest startup, a late join, switching, Edit after Stop and the failed-set fallback before saving.

## Historical DA-118 brief

Written 2026-12-31 by Claude for whoever claims DA-118 (suggested: Haz), from the code on main. Facts below were read in the code. Names marked "suggested" may change if you find something better: write the final names here.

**Goal:** the server changes the map after every four rounds, for everybody, without rejoining. The Skyscraper rooftop (DA-128), the map vote (DA-120) and every later map wait for this.

## Start here

This page is the whole assignment. No separate prompt is needed.

1. Read `AGENTS.md`, then this page. Claim DA-118 on main and work on your own branch. Suggested reasoning level: High.
2. Build what is listed below, and run every test in the test section.
3. Run `studio/CheckYard.luau` before and after every shared Studio edit. If it says MISSING, stop.
4. When done, write the real results and anything untested in `docs/TASKS.md`, with a note for Ben saying what each map must bring to work with the switcher.
5. Do not publish as part of this task.

## How it works today

- `Workspace.DropYard` holds everything. Only the harbour scenery is a separate set: `DropYard.Scenery.Harbour`, about 249 parts.
- The sea is **not** in that set. It is one part named `Harbor` directly in `DropYard`. A `Baseplate` in Workspace also hides anything below it.
- `ServerStorage.SceneryStore.Industrial` is an old skyline. It is not a map. Never pick maps by listing the store.
- `DropYard` is `ModelStreamingMode.Persistent`. Check that a set placed inside it later also loads completely, even parts 900 studs away.
- Daylight is set at the top of `DropClient`. `DropLight` saves the current light at the reveal and puts it back about one second into RESULTS.
- `Rounds` ends each round with RESULTS (4 s), RESET and a 0.4 s wait.

## What to build

1. **Map list**, `FirstDrop/Maps` (suggested): one entry per map with id, display name, set name, sea yes or no, and enabled yes or no. Harbour is enabled. Rooftop is listed but **not enabled** until Ben approves it (Rooftop was approved on 2026-12-31). Ben's yes is enough for every map, see docs/DECISIONS.md. With one enabled map the game behaves exactly as it does now.
2. **Server switcher**, new module `MapSwitcher` (suggested):
   - Swap by **moving** whole sets between `DropYard.Scenery` and `ServerStorage.SceneryStore`. Nothing is copied or destroyed, so an original can never be lost.
   - On maps without sea, move `Harbor` and `Baseplate` to the store too, and bring them back for the harbour.
   - Check that the new set exists before taking the old one away. If anything goes wrong, keep the old map, warn, and let the rounds continue.
   - Publish the current map id where late joiners also get it, for example a `Map` attribute on `FirstDrop`.
   - A new server may start on any enabled map.
3. **Rounds**, as small a change as possible: count finished rounds. After the fourth, change the map between RESET and the next BUILDING, never while a tower or drop is on screen. Failed rounds do not count. A failed swap must never fail a round.
4. **One place that chooses the next map**: random, never the map just played. The vote (DA-120) will later hand its winner to this same place.
5. **Client side**, a new script `MapClient` (suggested): when the map id changes, stop the old map's light and movement, wait until the new set has arrived, then start the new one. It must also work for a player who joins in the middle.
6. **A short cover** so nobody sees the world being rebuilt: a quick fade with NEXT MAP and the map name, only on a real map change. On each device it stays until the main parts of the new set have arrived: about one second normally, three seconds at most, so a slow phone never blocks the round or hides the build buttons for long. Building time does not start until the normal cover time is over. Simple is fine, Ben can make it pretty later.
7. **DevMode**: `map("Rooftop")` to force the next map in Studio, also for maps that are not enabled.

## The agreement between a map and the switcher

Every map may bring one client module with:

| Part | Meaning |
|---|---|
| `day` | Lighting values for this map |
| `dusk` | Lighting values during the drop, given to `DropLight` |
| `start(root)` | Starts sky, haze and movement on the set. Returns an object with `update(state)` and `stop()` |

- `stop()` removes everything `start` added and puts back everything it changed, except the `day` values, which the switcher handles.
- The switcher always goes back to one saved base before applying the next map, so settings never pile up.
- Map modules never touch `Harbor`, `Baseplate` or another map's set. Only the switcher does. **They may be missing**, so code must not index them directly.

**For Ben's Codex (DA-128, DA-133):** the current `WorldLife` reads `yard.Harbor` and `root.Parent.Harbour` directly, which will give an error once the switcher has moved them. `Sunset.apply` has no way back, `setDusk(nil)` would leave `DropLight` without values, and `DropClient` starts the rooftop only on join. Please fit these to the agreement above on your branch.

## Who edits what

| Haz (DA-118) | Ben (DA-128, DA-133) |
|---|---|
| New map list, switcher and `MapClient`, small changes in `Rounds` and `DevMode`, `CheckYard` | `DropLight`, `DropClient`, `Sunset`, `WorldLife`, `BuildRooftop` |

Do not edit Ben's files while his branch is open. If you need something in them, leave a note in the register.

`CheckYard` expects 240 harbour parts in `DropYard`. During Play the harbour can be in the store, so it must accept both places. In Edit mode the harbour stays in the yard, exactly as now.

## Test it without the rooftop

Build a tiny throwaway set in a **separate local Studio file**: a few big coloured blocks and its own sky colour. Never put it in the shared place.

- Harbour to test map and back at least ten times: part counts, light values, sea and baseplate are the same as at the start, and memory does not keep growing.
- Four rounds with bots, then the map changes. Never the same map twice in a row when two or more are enabled.
- Pads, cranes, crowd platform, tower heights and damage are identical on both maps. Nobody falls or gets moved.
- A second client joining in the middle of a round sees the right map and light.
- A missing or broken set: the old map stays and rounds continue.
- Only the harbour enabled: no cover, no swap, nothing changes for players.
- `studio/CheckYard.luau` before and after. No console errors.
- Record the longest single frame and the memory during a swap. If it stutters, move the set in smaller groups under the cover. Real phone still to do.

## Not in this task

The vote (DA-120), Robux map choice, weather, new scenery, moving the rooftop into the shared place, and publishing.

## Final names (DA-118, Haz, 2026-12-31)

- **Map list:** `ReplicatedStorage.FirstDrop.Maps`. Entry: `{id, name, set, sea, enabled, client}`. Harbour enabled; Rooftop listed, `enabled=false`, `set="Rooftop"`, no `client` yet.
- **Switcher:** `ServerScriptService.MapSwitcher`. `init()`, `show(id)`, `pick()` (forced or voted id first, else random enabled, never the current), `force(id)` (the hook for the DA-120 vote), `roundDone()` (called by Rounds after every finished round; changes every `every=4`), `register(def)` (DevMode test maps).
- **Published map (late joiners):** attributes on `ReplicatedStorage.FirstDrop`: `Map`, `MapName`, `MapSet`, `MapClient` (module name or empty), `MapSeq` (goes up on every change).
- **Client:** `StarterPlayerScripts.MapClient`. Cover `PlayerGui.MapCover` only on a real change, at least 1 s, at most about 3 s. Saves one base light on first use and returns to it before each map. Calls `DropLight.setDusk(def.dusk or nil)` only if `DropLight` has `setDusk`.
- **Rounds:** waits 1.2 s after a change before the next BUILDING. Failed rounds do not count.
- **DevMode:** `map(id)` forces the next change (also disabled maps), `mapnow(id)` swaps at once (testing), `testmap()` adds a throwaway `TestBlocks` set and `TestMapClient` for this Play session only.

**What each new map must bring:** a Model named as its `set` (built by a studio script, parts Locked), initially built in `ServerStorage.SceneryStore` and staged as described above, plus an entry in `Maps`. Optionally a client ModuleScript in `FirstDrop` named in `client` with `day`, `dusk` and `start(root)` returning `{update(state), stop()}`. Never read `Harbor`, `Baseplate` or another map's set. Keep the Harbour in `DropYard.Scenery` in Edit mode.
