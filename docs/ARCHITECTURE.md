# V0.1 source map

The src tree mirrors Studio services. Files ending .server.luau are Scripts, .client.luau are LocalScripts, other src files are ModuleScripts. Remove suffixes for instance names.

- ServerScriptService/Rounds owns queue, six slots, phases, deadlines, session designs and DropWins. Damage walks down from impact and excludes disconnected layers. Scoring compares surviving floors, summed surviving HP and spend.
- ServerScriptService/DevMode is a Studio-only test hook used by Rounds (bots, forced payload, time scale, skip) through ServerStorage.DropDev. It is inert on live servers. See AGENTS.md.
- ReplicatedStorage/FirstDrop is a Folder. Signal is a RemoteEvent. Clients send Sync or an action and round number. The server identifies the sender, validates edits and broadcasts snapshots. Materials, Objects, Tower and Plots provide shared definitions and build helpers.
- StarterPlayer/StarterPlayerScripts/DropClient connects HUD, View and Effects. Effects uses Parts to build local visuals and server time to animate impacts. Debris never determines score.
- Workspace/DropYard is a persistent model. studio/BuildYard.luau preserves the two original construction steps. This is a source snapshot, not a full place export.

## Restore in a disposable blank baseplate

In Edit mode create the service children above, including FirstDrop/Signal. Copy each src file into its corresponding instance. Run studio/BuildYard.luau once in the Studio command bar after Parts and Plots exist. It requires an empty DropYard path. Keep default spawn, sky and baseplate. Compare six bays and 576 yard descendants, then Play and follow TESTING.md. Never run the builder over a shared place. Restore has not been independently tested.

GitHub main holds integrated source. Studio and Git are manually synchronized. Compare source before edits and export changed scripts back to the matching paths before handoff. Cloud place settings and unrelated template assets are outside this snapshot.
