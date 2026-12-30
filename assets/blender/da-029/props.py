import bpy, bmesh, json, os, sys
from mathutils import Vector

argv = sys.argv
outdir = os.path.abspath(argv[argv.index("--") + 1]) if "--" in argv else os.path.abspath("props_out")
os.makedirs(outdir, exist_ok=True)

bpy.ops.wm.read_factory_settings(use_empty=True)
scene = bpy.context.scene
scene.unit_settings.system = 'METRIC'
scene.unit_settings.scale_length = 1.0  # 1 Blender unit = 1 stud

def lin(c):
    return c / 12.92 if c <= 0.04045 else ((c + 0.055) / 1.055) ** 2.4

def make_mat(name, hx):
    rgb = [int(hx[i:i + 2], 16) / 255 for i in (1, 3, 5)]
    lrgb = [lin(c) for c in rgb]
    m = bpy.data.materials.new(name)
    m.use_nodes = True
    bsdf = m.node_tree.nodes.get("Principled BSDF")
    if bsdf:
        bsdf.inputs["Base Color"].default_value = (*lrgb, 1.0)
        bsdf.inputs["Roughness"].default_value = 0.85
    m.diffuse_color = (*lrgb, 1.0)
    return m

P = {
    "verm": make_mat("Vermilion", "#E45C42"),
    "light": make_mat("LightStripe", "#F5F0E6"),
    "navy": make_mat("Navy", "#20344B"),
    "orange": make_mat("CrateOrange", "#EFA153"),
    "stone": make_mat("WarmConcrete", "#DAD4C6"),
    "yellow": make_mat("JerseyYellow", "#FFC83D"),
}

def add_box(bm, c, s, mi):
    res = bmesh.ops.create_cube(bm, size=1.0)
    bmesh.ops.scale(bm, vec=s, verts=res["verts"])
    bmesh.ops.translate(bm, vec=c, verts=res["verts"])
    for f in {f for v in res["verts"] for f in v.link_faces}:
        f.material_index = mi

def add_frustum(bm, z0, z1, r0, r1, mi, segs=12):
    res = bmesh.ops.create_cone(bm, cap_ends=True, cap_tris=False, segments=segs,
                                radius1=r0, radius2=r1, depth=z1 - z0)
    bmesh.ops.translate(bm, vec=(0, 0, (z0 + z1) / 2), verts=res["verts"])
    for f in {f for v in res["verts"] for f in v.link_faces}:
        f.material_index = mi

def traffic_cone(bm):
    add_box(bm, (0, 0, 0.03), (0.8, 0.8, 0.06), 1)
    add_frustum(bm, 0.06, 0.95, 0.30, 0.05, 0)
    add_frustum(bm, 0.35, 0.50, 0.213, 0.173, 2)
    add_frustum(bm, 0.65, 0.80, 0.134, 0.095, 2)

def crate_stack(bm):
    for x in (-1.2, 0.0, 1.2):
        add_box(bm, (x, 0, 0.1), (0.4, 2.4, 0.2), 1)
    for y in (-1.0, 0.0, 1.0):
        add_box(bm, (0, y, 0.3), (3.0, 0.4, 0.2), 1)
    for x in (-0.75, 0.75):
        add_box(bm, (x, 0, 0.95), (1.4, 1.2, 1.1), 0)
    add_box(bm, (0, 0, 2.05), (1.4, 1.2, 1.1), 1)

def jersey_barrier(bm):
    add_box(bm, (0, 0, 0.275), (4.0, 0.9, 0.55), 0)
    add_box(bm, (0, 0, 0.775), (4.0, 0.45, 0.45), 0)
    add_box(bm, (0, 0, 0.66), (4.0, 0.47, 0.14), 1)

def build(name, slots, fn):
    bm = bmesh.new()
    fn(bm)
    bmesh.ops.triangulate(bm, faces=bm.faces[:])
    xs = [v.co.x for v in bm.verts]; ys = [v.co.y for v in bm.verts]; zs = [v.co.z for v in bm.verts]
    dims = [round(max(xs) - min(xs), 3), round(max(ys) - min(ys), 3), round(max(zs) - min(zs), 3)]
    off = Vector(((max(xs) + min(xs)) / 2, (max(ys) + min(ys)) / 2, min(zs)))
    for v in bm.verts:
        v.co -= off
    me = bpy.data.meshes.new(name)
    bm.to_mesh(me)
    bm.free()
    for m in slots:
        me.materials.append(m)
    ob = bpy.data.objects.new(name, me)
    bpy.context.scene.collection.objects.link(ob)
    return ob, len(me.polygons), dims

def select_only(ob):
    bpy.ops.object.select_all(action='DESELECT')
    ob.select_set(True)
    bpy.context.view_layer.objects.active = ob

specs = [
    ("traffic_cone", [P["verm"], P["navy"], P["light"]], traffic_cone),
    ("crate_stack", [P["orange"], P["stone"]], crate_stack),
    ("jersey_barrier", [P["yellow"], P["navy"]], jersey_barrier),
]
objs = []
for name, slots, fn in specs:
    ob, tris, dims = build(name, slots, fn)
    ob.scale = (2.5, 2.5, 2.5)  # Roblox character is about 5 studs tall
    dims = [round(d * 2.5, 2) for d in dims]
    select_only(ob)
    bpy.ops.object.transform_apply(location=True, rotation=True, scale=True)
    fbx_path = os.path.join(outdir, name + ".fbx")
    bpy.ops.export_scene.fbx(filepath=fbx_path, use_selection=True, object_types={'MESH'},
                             axis_forward='-Z', axis_up='Y', apply_unit_scale=True,
                             apply_scale_options='FBX_SCALE_NONE', bake_space_transform=False,
                             use_mesh_modifiers=True, add_leaf_bones=False, bake_anim=False, path_mode='AUTO')
    objs.append(ob)
    print("PROP " + json.dumps({"name": name, "tris": tris, "dimensions": dims}), flush=True)

for i, ob in enumerate(objs):
    ob.location.x = i * 4.0
blend_path = os.path.join(outdir, "demolition_props.blend")
bpy.ops.wm.save_as_mainfile(filepath=blend_path)
print("PROP " + json.dumps({"blend": os.path.basename(blend_path)}), flush=True)
