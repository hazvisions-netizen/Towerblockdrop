# V0.1 source map

The src tree mirrors Studio services. Files ending .server.luau are Scripts, .client.luau are LocalScripts, other src files are ModuleScripts. Remove suffixes for instance names.

- ServerScriptService/Rounds owns queue, six slots, phases, deadlines, session savings and DropWins. Damage walks down from impact and excludes disconnected layers. Scoring compares surviving floors, summed surviving HP and spend.
- ServerScriptService/DevMode is a Studio-only test hook used by Rounds (bots, forced payload, time scale, skip) through ServerStorage.DropDev. It is inert on live servers. See AGENTS.md.
- ReplicatedStorage/FirstDrop is a Folder. Signal is a RemoteEvent. Clients send Sync or an action and round number. The server identifies the sender, validates edits and broadcasts snapshots. Materials, Objects, Tower and Plots provide shared definitions and build helpers.
- StarterPlayer/StarterPlayerScripts/DropClient connects HUD, View and Effects. Effects uses Parts to build local visuals and server time to animate impacts. Debris never determines score.
- Workspace/DropYard is a persistent model. studio/BuildYard.luau preserves the two original construction steps. This is a source snapshot, not a full place export.

## Restore in a disposable blank baseplate

In Edit mode create the service children above, including FirstDrop/Signal. Copy each src file into its corresponding instance. Run studio/BuildYard.luau once in the Studio command bar after Parts and Plots exist. It requires an empty DropYard path. Keep default spawn, sky and baseplate. Compare six bays and 576 yard descendants, then Play and follow TESTING.md. Never run the builder over a shared place. Restore has not been independently tested.

GitHub main holds integrated source. Studio and Git are manually synchronized. Compare source before edits and export changed scripts back to the matching paths before handoff. Cloud place settings and unrelated template assets are outside this snapshot.

## Public standings contract (DA-077)

Read-only, from the public Signal state that every client already receives. No private progression is in it, and nothing new is replicated beyond one number per row and one flag.

- `state.rows[i]`: `id`, `name`, `plot`, `stack` (floor keys, tower height = `#stack`), `ready`, `wins` (session wins on this server, bots included, carried across rounds), and after COUNTDOWN `hit` (`hit.alive` = floors that survive this drop) and after RESOLUTION `rank`.
- `state.confirmed`: `true` from RESOLUTION until RESET. Before it, `hit.alive` is a preview for presentation only (DROP animation); treat rank and survivors as final only when `confirmed`.
- `rank`: 1 is best. Ties share a rank (rank counts rows strictly ahead: more surviving floors, then more remaining HP, then cheaper tower). With zero survivors everyone can still have a rank but nobody wins (`state.winners` is empty and `wins` does not change).
- `wins` increases only for rank 1 with `hit.alive > 0`, the same rule as `Player.DropWins`. Bots get `wins` but never `DropWins`.
- Spectators and queued players are not in `rows`. A player who leaves is removed from `rows` and their session wins are dropped; ranks are frozen at RESOLUTION, so a leaver can leave a gap.
- Between rounds `rows` is empty; use `Player.DropWins` for a session board of real players.

## Fresh rounds (DA-157)

- The mode's base `state.rules.budget` and floor limit do not change. Each public player row carries `saved` (incoming), `budget` (base plus saved), `limit` (same as mode), and `nextSaved` (server preview). Tower edits, cards and One Move use that row's limits.
- `Tower.rollover` caps unspent credits at `RoundRules.savingsCap`. An empty final stack preserves the incoming savings, including after Undo or Reset. The server stages this at build close and commits only after successful reset and map handling. Failed rounds keep the old balance. No purchase, award or persistent record. Leaving discards it.
- Player stacks and shield marks last through RESULTS only. RESET clears the rows and allows one second for client cleanup before map preview. Each Studio bot uses a fresh copy of its test stack. Studio server `DropDev:Invoke("savings", amount, optionalUserId)` overrides the next starting balance once, capped. Clients cannot invoke it.

## Boosts and chaos contract (DA-121, DA-122, DA-125)

Purchases stay off (`Purchases.config.ENABLED=false`, product ids nil in `Boosts.PRODUCTS` and `Chaos.PRODUCTS`) until Ben and Haz both approve. Everything below works in Studio through DevMode `boost(kind, n)` and `chaos(kind, object)`.

- **Shield Floor (public):** `state.rows[i].shield` is the index of that player's Shield Floor (nil when none). Everyone can see it. During BUILDING the client sends Signal key `"Shield:<floor>"` (`"Shield:0"` clears); the server accepts it only with stock of at least 1 and a floor that exists, and clears it if that floor is removed. The boost is spent as the drop starts and refunded if the round fails. In `hit` after COUNTDOWN, `hit.shielded` is true when the shield actually held; `hit.states[shield]` is then 8 and every floor above it still falls.
- **Boost stock (private):** the player's private state carries `boosts={stock={Shield=n},products={Shield=id or nil}}`. A buy button must use the live price from `MarketplaceService:GetProductInfo` and only appear when the product id is set.
- **Free boost:** one free Shield per UTC day, given after the player's first played round.
- **Chaos (public):** `state.chaos={kind="Choose"|"Meteor",by=<buyer name>,object=<payload id for Choose>}` from the first phase of the round until RESET, so it is announced before building starts; `state.chaosQueue` is how many are waiting (max 3; hide the buy buttons when it is 3). At most every other round. A Meteor Drop uses the round's payload at 1.6x strength against every tower, the buyer's included. Before buying Choose, the client sends `"Chaos:pick:<1-6>"`; with no pick it is the Bowling Ball, never random.
