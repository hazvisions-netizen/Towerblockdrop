# Lagoon · DA-134

Run `node art/harbour/lagoon.js` with Node 26 to reproduce these original PNGs. The writer reuses the project's underwater PNG encoder. Sky colour comes from the cube direction, tide from two warped periodic waves, and shoal from a radial sand shelf with refracted bands. No external art, runtime image editing or mesh permissions.

| File | Roblox image | Use |
|---|---:|---|
| sky.png | 111963916668485 | Four sky walls |
| zenith.png | 80724863494153 | Upper sky |
| nadir.png | 89884182728484 | Lower sky |
| tide.png | 117608760446579 | Two crossing ripples |
| shoal.png | 80538172141936 | Seabed |

Uploaded under the same owner as the project sea art. No distribution or access changes. Studio fetched all five successfully. The horn uses [Pro Sound Effects, Ship Horn USS Constellation 2](https://create.roblox.com/store/asset/9119077419) from the Roblox sound library. No audio upload.

In a separate Studio test copy with the branch modules, run `studio/BuildHarbourNew.luau` in Edit. Play and use `game.ServerStorage.DropDev:Invoke("mapnow","HarbourNew")` from the server. The local viewer also has an edit-only storage label at MapDisplay.DisplaySigns.HarbourNew so CheckYard can check the disabled entry. The test copy keeps the model in SceneryStore. Do not rebuild the shared display.
