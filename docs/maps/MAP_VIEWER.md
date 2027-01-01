# Map Viewer

Open **DropAnything MAP VIEWER - DO NOT PUBLISH.rbxl** from the local backups folder. Stay in Edit. Never publish this file. The DA-143 release is separate.

Open **Plugins → Map Viewer**. Check the date and version at the top.

- **ALL MAPS** frames the whole row. The rooftop sky walls disappear here so you can see the city from above.
- Pick a name to see its building view. Fly normally in Studio. The other worlds are temporarily in ServerStorage.
- **BUILD** frames bay four. **CROWD** looks over the rail. **WIDE** takes in the full yard.
- **REBUILD** replaces the display copies using this file’s stored sets. It cannot download an update. Save the viewer on ALL MAPS.
- **BEFORE / AFTER** swaps the original harbour and its replacement without moving your camera. Only use a newer baseline version when the harbour has actually changed.

The two stacks use Models.floor. The time of day comes from each client module. The sky setup is static. No round, character, nameplate, surprise or animation runs. Play is unnecessary.

## First setup on another computer

1. Download a copy of the saved game through Studio’s File menu. Give it the exact filename above. Close the cloud tab or keep it separate. Open the downloaded file and confirm it is an offline file.
2. In the local copy only, set the source version and date on line 2 of [SetupMapViewer](../../studio/SetupMapViewer.luau). Run that file once in the Command Bar. This disables game scripts, keeps originals and marks the viewer.
3. For manual plugin installation, create a temporary Folder named DropAnythingViewer in a blank local Studio file. Inside it, put a ModuleScript named MapViewer with [the viewer source](../../studio/MapViewer.luau) and a Script named Panel with [the panel source](../../studio/MapViewer.plugin.luau). Right-click the folder and choose **Save as Local Plugin**. Reopen the viewing copy. The plugin loads in each Studio session and shows **Viewer file only** elsewhere.
4. Press **REBUILD**, then save locally. Keep the file off GitHub.

## Refresh

Download a fresh copy under the same filename in a new folder. Keep the old viewer. Run setup with the new date and version. For a changed harbour, export the old viewer’s **ServerStorage → MapViewer → HARBOUR BEFORE** as a local model. In the new viewer replace only the new baseline with that saved model, retaining its original Baseline attribute. Press **REBUILD**. Reopen if you changed module sources. Map names, counts and sets come from FirstDrop.Maps. Future custom sky effects need a still equivalent in the plugin.

Never run setup or move any models in Team Create.
