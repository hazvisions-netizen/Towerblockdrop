-- DA-118 map list (shared). One entry per map. `set` is the Model name in Workspace.DropYard.Scenery when shown and
-- in ServerStorage.SceneryStore when stored. `sea` keeps the Harbor water part and the Baseplate. `client` names an
-- optional FirstDrop ModuleScript with {day, dusk, start(root)} (docs/maps/MAP_SWITCHER.md). Only enabled maps are
-- picked; disabled ones can still be forced with DevMode map(id). With one enabled map nothing ever changes.
return {
 {id="Harbour",name="The Harbour",set="Harbour",parts=249,sea=true,enabled=true},
 {id="Rooftop",name="Skyscraper Rooftop",set="Rooftop",home=Vector3.new(0,549.5,0),sea=false,parts=1964,client="Sunset",enabled=true},
 {id="Moon",name="Moon Base",set="Moon",home=Vector3.zero,sea=false,parts=4895,client="Moon",enabled=true},
 {id="Everest",name="Everest Summit",set="Everest",home=Vector3.zero,parts=10446,sea=false,client="Everest",enabled=true},
 {id="Underwater",name="Sunken Kingdom",set="Underwater",home=Vector3.zero,parts=23295,sea=false,client="Underwater",enabled=true},
 {id="HarbourNew",name="Lagoon",set="HarbourNew",home=Vector3.zero,sea=false,parts=22197,client="HarbourNew",enabled=false},
}
