-- DA-118 map list (shared). One entry per map. `set` is the Model name in Workspace.DropYard.Scenery when shown and
-- in ServerStorage.SceneryStore when stored. `sea` keeps the Harbor water part and the Baseplate. `client` names an
-- optional FirstDrop ModuleScript with {day, dusk, start(root)} (docs/maps/MAP_SWITCHER.md). Only enabled maps are
-- picked; disabled ones can still be forced with DevMode map(id). With one enabled map nothing ever changes.
return {
 {id="Harbour",name="The Harbour",set="Harbour",sea=true,enabled=true},
 {id="Rooftop",name="Skyscraper Rooftop",set="Rooftop",sea=false,client="Sunset",enabled=true},
 {id="Moon",name="Moon Base",set="Moon",sea=false,client="Moon",enabled=true},
}
