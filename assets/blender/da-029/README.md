# DA-029 arena props (prototype)

Built headless by `props.py` with Blender 5.2: `blender --background --factory-startup --python props.py -- <outdir>`.

| Prop | Tris | Size (studs) | Palette |
|---|---|---|---|
| traffic_cone | 144 | 2.0 x 2.0 x 2.38 | #E45C42, #F5F0E6 stripes, #20344B base |
| crate_stack | 108 | 7.5 x 6.0 x 6.5 | #EFA153 crates, #DAD4C6 pallet and top crate |
| jersey_barrier | 36 | 10.0 x 2.25 x 2.5 | #FFC83D, #20344B band |

All are well under a 500-tri mobile budget. Origin is at the base centre, 1 unit = 1 stud, FBX up axis Y.

Import still needs a human: Studio 3D Importer (Home > Import 3D), then place outside the six plot sightlines, for example at the yard ends around x = +/-77, z = -20..20, outside the rail fence. Check the overview camera at (25,50,105) toward (0,16,0) stays clear.
