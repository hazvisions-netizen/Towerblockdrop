# DA-150 · Map display

[Startup and recovery](MAP_SWITCHER.md) · [Team Create and local Play checks](../../reviews/v0.10/map-viewer/README.md)

In Edit, Harbour stays at the origin. The four other **original** models live directly under `Workspace.MapDisplay`. Edit the children of the claimed model in place. Never move its root or adjust its pivot, `MapHome` or `DisplayX`. A point at game X is at X + DisplayX in Edit. Do not bake the offset into builder source. Make corresponding edits to the builder and update `Maps.parts` if needed. Run CheckYard before and after edits. Leave DisplayYards and DisplaySigns alone. They are regenerated from the yard and map list.

## Lighting

Edit daylight is for placing scenery. Keep the original Sky, Atmosphere and effects in `ServerStorage.GameLighting` and leave `LightingPreset` in Lighting. The server restores game values before map selection and has a v80 fallback in `ServerScriptService.GameLighting`. Preview lighting changes in Play.

## Camera toolbar

Ben's local toolbar is installed under **Plugins → Drop Anything · Maps**. If Studio opens with wide margins, press **ALL MAPS** once the viewport has finished loading. Each editor installs their own toolbar. The saved display works without it.

DropAnythingMaps is local to each editor. **ALL MAPS** looks down the row. Use **Harbour**, **Rooftop**, **Moon**, **Everest** or **Underwater** to inspect the corresponding yard from inside its backdrop. ALL MAPS uses local transparency on the Rooftop and Moon sky shells. The individual views restore them. Changing views does not edit saved map properties or anyone else's camera. The coloured signs use Style.big at two scales. Use Play to see the real sky, lighting and actors.

To install manually, make a temporary model in a disposable local file. Put [MapViewer](../../studio/MapViewer.luau) in a ModuleScript named `MapViewer` and [the toolbar](../../studio/MapViewer.plugin.luau) in a sibling Script named `Main`. Right-click the model in Explorer, select **Save as Local Plugin**, name it **DropAnythingMaps**, then reopen Studio. Do not insert these scripts into the shared game or publish a plugin.
