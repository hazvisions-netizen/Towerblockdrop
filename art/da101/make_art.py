# DA-101 art pack. Original art, generated from scratch.
# Run: blender -b --factory-startup -P make_art.py [-- name name ...]
import bpy, bmesh, math, os, random, struct, sys, tempfile, zlib
import numpy as np
from mathutils import Matrix, Vector

HERE = os.path.dirname(os.path.abspath(__file__))
ONLY = sys.argv[sys.argv.index("--") + 1:] if "--" in sys.argv else []
INK, YELLOW, PAPER = "20344B", "FFC83D", "F5F0E6"
LIGHT = Vector((-0.45, -0.55, 0.95)).normalized()  # upper left, towards camera
PAD, LINE = 0.10, 0.030  # canvas padding and outline width, as a share of the canvas


# ---------- PNG output (straight alpha, no dark or white fringe) ----------
def write_png(name, rgba):
    h, w = rgba.shape[:2]
    raw = b"".join(b"\0" + rgba[y].tobytes() for y in range(h))
    chunk = lambda t, d: struct.pack(">I", len(d)) + t + d + struct.pack(">I", zlib.crc32(t + d))
    path = os.path.join(HERE, name + ".png")
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, "wb") as f:
        f.write(b"\x89PNG\r\n\x1a\n" + chunk(b"IHDR", struct.pack(">IIBBBBB", w, h, 8, 6, 0, 0, 0))
                + chunk(b"IDAT", zlib.compress(raw, 9)) + chunk(b"IEND", b""))
    print("WROTE", name, w, h)


# ---------- Blender helpers ----------
def lin(hexcol, k=1.0):
    c = [int(hexcol[i:i + 2], 16) / 255 for i in (0, 2, 4)]
    c = [min(1, x * k) if k <= 1 else x + (1 - x) * (k - 1) for x in c]
    return [x / 12.92 if x <= .04045 else ((x + .055) / 1.055) ** 2.4 for x in c] + [1]


def toon(hexcol, dark=.62, mid=.84, hi=1.22):
    m = bpy.data.materials.new("toon"); m.use_nodes = True
    n, l = m.node_tree.nodes, m.node_tree.links; n.clear()
    geo = n.new("ShaderNodeNewGeometry"); dot = n.new("ShaderNodeVectorMath"); dot.operation = "DOT_PRODUCT"
    dot.inputs[1].default_value = LIGHT
    ramp = n.new("ShaderNodeValToRGB"); r = ramp.color_ramp; r.interpolation = "CONSTANT"
    r.elements[0].color = lin(hexcol, dark); r.elements[1].position = .30; r.elements[1].color = lin(hexcol, mid)
    for p, k in ((.62, 1.0), (.93, hi)):
        e = r.elements.new(p); e.color = lin(hexcol, k)
    em = n.new("ShaderNodeEmission"); out = n.new("ShaderNodeOutputMaterial")
    l.new(geo.outputs["Normal"], dot.inputs[0]); l.new(dot.outputs["Value"], ramp.inputs[0])
    l.new(ramp.outputs[0], em.inputs[0]); l.new(em.outputs[0], out.inputs[0])
    return m


def flat(hexcol):
    m = bpy.data.materials.new("flat"); m.use_nodes = True
    n, l = m.node_tree.nodes, m.node_tree.links; n.clear()
    em = n.new("ShaderNodeEmission"); em.inputs[0].default_value = lin(hexcol)
    out = n.new("ShaderNodeOutputMaterial"); l.new(em.outputs[0], out.inputs[0])
    return m


def hull_mat():
    m = bpy.data.materials.new("hull"); m.use_nodes = True
    n, l = m.node_tree.nodes, m.node_tree.links; n.clear()
    geo = n.new("ShaderNodeNewGeometry"); mix = n.new("ShaderNodeMixShader")
    em = n.new("ShaderNodeEmission"); em.inputs[0].default_value = lin(INK)
    tr = n.new("ShaderNodeBsdfTransparent"); out = n.new("ShaderNodeOutputMaterial")
    l.new(geo.outputs["Backfacing"], mix.inputs[0]); l.new(em.outputs[0], mix.inputs[1])
    l.new(tr.outputs[0], mix.inputs[2]); l.new(mix.outputs[0], out.inputs[0])
    return m


def reset():
    bpy.ops.wm.read_factory_settings(use_empty=True)
    s = bpy.context.scene
    s.render.engine = "CYCLES"; s.cycles.device = "CPU"; s.cycles.samples = 48
    s.cycles.use_denoising = False; s.cycles.transparent_max_bounces = 32
    s.render.film_transparent = True; s.view_settings.view_transform = "Standard"
    s.render.image_settings.file_format = "PNG"; s.render.image_settings.color_mode = "RGBA"
    s.world = bpy.data.worlds.new("w")
    return s


def add(bm, mat, outline=True, M=None, smooth=False):
    if M is not None: bm.transform(M)
    bm.normal_update()  # stale normals flip rotated parts and drop their outline
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    me = bpy.data.meshes.new("m"); bm.to_mesh(me); bm.free()
    if smooth:
        for p in me.polygons: p.use_smooth = True
    me.materials.append(mat)
    o = bpy.data.objects.new("o", me); bpy.context.scene.collection.objects.link(o)
    o["outline"] = outline
    return o


def box(c, s, mat, bevel=.05, outline=True, M=None):
    bm = bmesh.new(); bmesh.ops.create_cube(bm, size=1)
    bm.transform(Matrix.Translation(c) @ Matrix.Diagonal((*s, 1)))
    if bevel: bmesh.ops.bevel(bm, geom=bm.edges[:], offset=bevel, segments=2, affect="EDGES", profile=.6)
    return add(bm, mat, outline, M)


def lathe(profile, mat, M=None, outline=True, seg=64, smooth=True):
    # closed (radius, z) loop turned around Z
    bm = bmesh.new(); rings = []
    for i in range(seg):
        a = 2 * math.pi * i / seg
        rings.append([bm.verts.new((r * math.cos(a), r * math.sin(a), z)) for r, z in profile])
    n = len(profile)
    for i in range(seg):
        A, B = rings[i], rings[(i + 1) % seg]
        for j in range(n): bm.faces.new((A[j], B[j], B[(j + 1) % n], A[(j + 1) % n]))
    bmesh.ops.remove_doubles(bm, verts=bm.verts, dist=1e-5)
    bmesh.ops.dissolve_degenerate(bm, dist=1e-6, edges=bm.edges)
    return add(bm, mat, outline, M, smooth)


def prism(pts, depth, mat, bevel=.0, outline=True, M=None):
    # polygon in XZ, pushed along Y
    bm = bmesh.new()
    f = bm.faces.new([bm.verts.new((x, -depth / 2, z)) for x, z in pts])
    g = bmesh.ops.extrude_face_region(bm, geom=[f])
    bmesh.ops.translate(bm, verts=[v for v in g["geom"] if isinstance(v, bmesh.types.BMVert)], vec=(0, depth, 0))
    if bevel: bmesh.ops.bevel(bm, geom=bm.edges[:], offset=bevel, segments=2, affect="EDGES")
    return add(bm, mat, outline, M)


def cut(o, c, s, bevel=0, rot=None):
    m = Matrix.Translation(c) @ (rot or Matrix.Identity(4))
    k = box((0, 0, 0), s, o.data.materials[0], bevel, False, m)
    d = o.modifiers.new("b", "BOOLEAN"); d.object = k; d.operation = "DIFFERENCE"; d.solver = "EXACT"
    dg = bpy.context.evaluated_depsgraph_get(); me = bpy.data.meshes.new_from_object(o.evaluated_get(dg))
    o.modifiers.clear(); o.data = me; bpy.data.objects.remove(k)


def shoot(name, size, direction, roll=0):
    s = bpy.context.scene
    cam = bpy.data.objects.new("c", bpy.data.cameras.new("c")); s.collection.objects.link(cam); s.camera = cam
    cam.data.type = "ORTHO"
    R = Vector(direction).to_track_quat("Z", "Y").to_matrix().to_4x4() @ Matrix.Rotation(math.radians(roll), 4, "Z")
    inv = R.inverted(); P = [inv @ (o.matrix_world @ v.co) for o in s.objects if o.type == "MESH" for v in o.data.vertices]
    lo = [min(p[i] for p in P) for i in (0, 1)]; hi = [max(p[i] for p in P) for i in (0, 1)]
    scale = max(hi[0] - lo[0], hi[1] - lo[1]) / (1 - 2 * PAD - 2 * LINE)
    cam.matrix_world = Matrix.Translation(R @ Vector(((lo[0] + hi[0]) / 2, (lo[1] + hi[1]) / 2, 20))) @ R
    cam.data.ortho_scale = scale; cam.data.clip_end = 100
    hm = hull_mat()
    for o in [o for o in s.objects if o.type == "MESH" and o["outline"]]:
        o.data.materials.append(hm)
        d = o.modifiers.new("h", "SOLIDIFY"); d.thickness = LINE * scale; d.offset = 1
        d.use_flip_normals = True; d.use_rim = False; d.material_offset = 1; d.use_even_offset = False
    s.render.resolution_x = s.render.resolution_y = size
    tmp = os.path.join(tempfile.gettempdir(), "da101_tmp.png"); s.render.filepath = tmp
    bpy.ops.render.render(write_still=True)
    img = bpy.data.images.load(tmp, check_existing=False)
    a = np.array(img.pixels[:]).reshape(size, size, 4)[::-1]
    a = np.clip(a * 255 + .5, 0, 255).astype(np.uint8).copy()
    a[a[..., 3] == 0, :3] = [int(INK[i:i + 2], 16) for i in (0, 2, 4)]
    write_png(name, a); os.remove(tmp)


Rx = lambda d: Matrix.Rotation(math.radians(d), 4, "X")
Ry = lambda d: Matrix.Rotation(math.radians(d), 4, "Y")
Rz = lambda d: Matrix.Rotation(math.radians(d), 4, "Z")
T = lambda *v: Matrix.Translation(v)
VIEW = (-.62, -1, .62)


# ---------- material icons ----------
def wood():
    w, g, end = toon("EFA153"), flat("B66B2A"), toon("FFD08A")
    for z, r in ((0, 26), (.56, -18)):
        M = T(0, 0, z) @ Rz(r)
        box((0, 0, 0), (2.0, .84, .50), w, .06, True, M)
        for y, x0, x1 in ((-.22, -.8, .35), (.04, -.4, .82), (.27, -.75, .1)):
            box(((x0 + x1) / 2, y, .255), (x1 - x0, .07, .02), g, 0, False, M)
        for x0, x1, zz in ((-.72, .25, .08), (-.05, .78, -.09)):
            box(((x0 + x1) / 2, -.425, zz), (x1 - x0, .02, .06), g, 0, False, M)
        for sx in (-1, 1): box((sx * 1.005, 0, 0), (.02, .62, .32), end, 0, False, M)
    shoot("icons/icon_wood", 256, VIEW)


def bamboo():
    g, node, leaf, inn = toon("8FD16B"), toon("6DB34C"), toon("4FA34A"), flat("DDF3B8")
    for x, y, h, tilt in ((-.56, .1, 2.0, -7), (0, -.12, 2.5, 0), (.56, .1, 1.75, 7)):
        M = T(x, y, 0) @ Ry(tilt)
        lathe([(0, -1), (.25, -1), (.25, h - 1), (0, h - 1)], g, M, smooth=False, seg=40)
        lathe([(0, h - 1), (.17, h - 1), (.17, h - .985), (0, h - .985)], inn, M, False)
        for k in (.32, .68):
            z = -1 + h * k
            lathe([(0, z - .07), (.29, z - .07), (.32, z), (.29, z + .07), (0, z + .07)], node, M, smooth=False, seg=40)
    pts = [(0, 0), (.22, .2), (.62, .26), (.98, .1), (.62, -.06), (.24, -.1)]
    prism(pts, .06, leaf, 0, True, T(.12, -.55, .32) @ Ry(-22))
    shoot("icons/icon_bamboo", 256, (-.25, -1, .55))


def brick():
    b, b2, m = toon("E45C42"), toon("F07A5A"), toon("FFE9C9", .74, .9, 1.0)
    box((0, 0, 0), (2.2, .72, 1.62), m, .02)
    H = .46
    for r in range(3):
        z = (r - 1) * .55
        rows = [(-.56, .98), (.56, .98)] if r != 1 else [(-.86, .42), (0, 1.1), (.86, .42)]
        for i, (x, w) in enumerate(rows):
            box((x, -.02, z), (w, .86, H), b2 if (r + i) % 3 == 1 else b, .05, False)
    shoot("icons/icon_brick", 256, VIEW)


def rubber():
    t, tread, rim = toon("38D6B3"), toon("22A98D"), toon("1B8B77")
    M = Rx(90)
    lathe([(.50, -.38), (.92, -.40), (1.06, -.27), (1.06, .27), (.92, .40), (.50, .38), (.44, .28), (.44, -.28)], t, M)
    lathe([(.60, -.425), (.68, -.425), (.68, -.37), (.60, -.37)], rim, M, False)
    for i in range(14):
        box((1.09, 0, 0), (.16, .78, .24), tread, .03, True, Ry(i * 360 / 14))
    shoot("icons/icon_rubber", 256, (-.70, -1, .42))


def concrete():
    c, spot = toon("DAD4C6", .60, .82, 1.5), flat("A8A295")
    hole, wall = flat("5E6472"), flat("9A948A")
    chips = (((-.98, -.58, .72), (.72, .62, .6), Rz(38) @ Ry(40)), ((.98, -.58, -.70), (.62, .6, .6), Rz(-40) @ Ry(35)), ((.98, .58, .72), (.5, .5, .5), Rz(38) @ Ry(40)))
    clear = bpy.data.materials.new("clear"); clear.use_nodes = True
    n, l = clear.node_tree.nodes, clear.node_tree.links; n.clear()
    tr = n.new("ShaderNodeBsdfTransparent"); out = n.new("ShaderNodeOutputMaterial"); l.new(tr.outputs[0], out.inputs[0])
    for mat, line in ((c, False), (clear, True)):  # second copy only carries the outline
        o = box((0, 0, 0), (1.9, 1.15, 1.4), mat, .06, line)
        for at, size, rot in chips: cut(o, at, size, 0, rot)
        if line: o.data.transform(Matrix.Scale(1.012, 4))  # avoid coincident faces
    for x in (-.42, .42):  # painted wells: no outline artefacts inside the holes
        box((x, .02, .703), (.60, .64, .012), hole, 0, False)
        box((x, .24, .711), (.60, .20, .012), wall, 0, False)
    for x, z, r in ((-.55, -.32, .10), (.10, .10, .07), (.58, .28, .11), (-.12, -.42, .065), (.36, -.22, .075)):
        lathe([(0, 0), (r, 0), (r, .02), (0, .02)], spot, T(x, -.575, z) @ Rx(90), False)
    shoot("icons/icon_concrete", 256, (-.55, -1, .85))


def steel():
    s, bolt = toon("74ABF0", .55, .80, 1.55), flat("DCEBFF")
    a, b, t, h = .82, .17, .30, .85
    pts = [(-a, -h), (a, -h), (a, -h + t), (b, -h + t), (b, h - t), (a, h - t), (a, h), (-a, h), (-a, h - t), (-b, h - t), (-b, -h + t), (-a, -h + t)]
    prism(pts, 2.2, s, .035)
    for y in (-.75, -.1, .55):
        for x in (-.48, .48):
            lathe([(0, 0), (.15, 0), (.12, .09), (0, .11)], bolt, T(x, y, h), False, 24)
    shoot("icons/icon_steel", 256, (-.75, -1, .62))


# ---------- object sprites ----------
def star(r1, r2, n=5):
    return [((r1 if i % 2 == 0 else r2) * math.sin(math.pi * i / n), (r1 if i % 2 == 0 else r2) * math.cos(math.pi * i / n)) for i in range(2 * n)]


def coin(name, direction):
    g, d, e = toon(YELLOW, .72, .94, 1.5), flat("EFA01E"), flat("FFEFA8")
    M = Rx(90)
    lathe([(0, -.16), (.94, -.16), (1, -.1), (1, .1), (.94, .16), (0, .16)], g, M, smooth=False)
    lathe([(0, .16), (.76, .16), (.76, .175), (0, .175)], d, M, False)
    prism(star(.60, .29), .04, flat('B96A10'), 0, False, T(.05, -.19, -.06))
    prism(star(.60, .29), .04, e, 0, False, T(0, -.24, 0))
    shoot(name, 512, direction)


def spring():
    s = toon("A9C4E8", .52, .80, 1.7); turns, r, tube, h = 3.5, .66, .11, 2.6
    bm = bmesh.new(); N, K = 260, 14; rings = []
    for i in range(N + 1):
        u = i / N; a = 2 * math.pi * turns * u; z = h * (u - .5)
        c = Vector((r * math.cos(a), r * math.sin(a), z))
        t = Vector((-r * math.sin(a), r * math.cos(a), h / (2 * math.pi * turns))).normalized()
        n1 = Vector((math.cos(a), math.sin(a), 0)); n2 = t.cross(n1)
        rings.append([bm.verts.new(c + tube * (n1 * math.cos(2 * math.pi * k / K) + n2 * math.sin(2 * math.pi * k / K))) for k in range(K)])
    for A, B in zip(rings, rings[1:]):
        for k in range(K): bm.faces.new((A[k], A[(k + 1) % K], B[(k + 1) % K], B[k]))
    bm.faces.new(rings[0]); bm.faces.new(rings[-1])
    add(bm, s, True, None, True)
    shoot("vfx/spring", 512, (0, -1, .22), 14)


def feather(name, seed, bend, tint):
    rnd = random.Random(seed)
    up, low, quill = flat(tint), flat("D9D3C6"), flat("B9AE98")
    N = 60; spine = lambda u: Vector((bend * math.sin(u * 1.9) * .55, 0, 2.6 * u - 1.3))
    width = lambda u: .52 * math.sin(math.pi * min(1, max(0, (u - .16) / .84)) ** .72) ** .75 if u > .16 else 0
    for side, mat in ((-1, up), (1, low)):
        notch = {rnd.randrange(16, 50) for _ in range(3)}
        edge = []
        for i in range(N + 1):
            u = i / N; w = width(u) * (.62 if i in notch else 1)
            edge.append(spine(u) + Vector((side * w, 0, .16 * w)))
        bm = bmesh.new()
        A = [bm.verts.new(spine(i / N) + Vector((0, -.03, 0))) for i in range(N + 1)]
        B = [bm.verts.new(p + Vector((0, -.03, 0))) for p in edge]
        A2 = [bm.verts.new(v.co + Vector((0, .06, 0))) for v in A]; B2 = [bm.verts.new(v.co + Vector((0, .06, 0))) for v in B]
        for i in range(N):
            for f in ((A[i], A[i + 1], B[i + 1], B[i]), (A2[i], B2[i], B2[i + 1], A2[i + 1]), (B[i], B[i + 1], B2[i + 1], B2[i]), (A[i], A2[i], A2[i + 1], A[i + 1])):
                bm.faces.new(f)
        bmesh.ops.remove_doubles(bm, verts=bm.verts, dist=1e-4)
        add(bm, mat, True)
    pts = [spine(u / 30) for u in range(-3, 27)]
    prism([(p.x - .035, p.z) for p in pts] + [(p.x + .035, p.z) for p in reversed(pts)], .14, quill, 0, True)
    shoot(name, 512, (0, -1, 0), 24 if bend > 0 else -30)


# ---------- painted sprites (white, made to be tinted) ----------
S = 1024
yy, xx = np.mgrid[0:S, 0:S]; X = (xx + .5) / S * 2 - 1; Y = 1 - (yy + .5) / S * 2
RR, TH = np.hypot(X, Y), np.arctan2(Y, X)
step = lambda a, b, v: (lambda t: t * t * (3 - 2 * t))(np.clip((v - a) / (b - a), 0, 1))


def paint(name, grey, alpha):
    a = alpha.reshape(S // 2, 2, S // 2, 2); g = (grey * alpha).reshape(S // 2, 2, S // 2, 2).sum((1, 3))
    asum = a.sum((1, 3)); g = np.where(asum > 1e-6, g / np.maximum(asum, 1e-6), 1.0)
    out = np.empty((S // 2, S // 2, 4), np.uint8)
    out[..., :3] = np.clip(g * 255 + .5, 0, 255).astype(np.uint8)[..., None]
    out[..., 3] = np.clip(asum / 4 * 255 + .5, 0, 255).astype(np.uint8)
    write_png(name, out)


def ring():
    # hard, slightly angular leading edge with uneven spikes trailing inwards
    rnd = np.random.default_rng(21); n = 30; turn = (TH / (2 * np.pi)) % 1 * n
    k = np.floor(turn).astype(int) % n; f = turn - np.floor(turn)
    length = rnd.uniform(.10, .42, n); lean = rnd.uniform(.3, .7, n)
    saw = np.where(f < lean[k], f / lean[k], (1 - f) / (1 - lean[k]))
    wob = rnd.uniform(-.022, .022, n); outer = .925 + wob[k] * (1 - f) + wob[(k + 1) % n] * f
    inner = .775 - length[k] * saw ** 1.6
    hard = step(inner, inner + .012, RR); edge = 1 - step(outer - .006, outer + .006, RR)
    fade = .30 + .70 * step(.42, .80, RR)
    paint("vfx/shockwave_ring", np.ones((S, S)), hard * edge * fade)

def ring_burst():
    rnd = np.random.default_rng(7); n = 26; a = np.zeros((S, S))
    for i in range(n):
        c = 2 * np.pi * (i + rnd.uniform(-.25, .25)) / n; d = np.angle(np.exp(1j * (TH - c)))
        r0, r1, w = rnd.uniform(.42, .56), rnd.uniform(.80, .95), rnd.uniform(.045, .085)
        u = np.clip((RR - r0) / (r1 - r0), 0, 1); half = w * np.sin(np.pi * u ** 1.7) * .62
        a = np.maximum(a, (1 - step(half - .008, half + .004, np.abs(d) * RR)) * ((RR > r0 + .02) & (RR < r1 - .004)))

    paint("vfx/shockwave_streaks", np.ones((S, S)), a)


def blur(a, r):
    for ax in (0, 1):
        for _ in range(2):
            c = np.cumsum(np.pad(a, [(r + 1, r) if i == ax else (0, 0) for i in (0, 1)], mode="edge"), axis=ax)
            hi, lo = [slice(None)] * 2, [slice(None)] * 2; hi[ax], lo[ax] = slice(2 * r + 1, None), slice(None, -2 * r - 1)
            a = (c[tuple(hi)] - c[tuple(lo)]) / (2 * r + 1)
    return a


def smoke(name, seed):
    rnd = np.random.default_rng(seed); n = 9
    blobs = [(0, 0, .48, .0)]
    for i in range(n):
        t = 2 * np.pi * (i + rnd.uniform(-.2, .2)) / n; d = rnd.uniform(.42, .52)
        blobs.append((d * np.cos(t), d * np.sin(t) * .92, rnd.uniform(.25, .37), rnd.uniform(0, .25)))
    for _ in range(6):
        t = 2 * np.pi * (_ + rnd.uniform(-.3, .3)) / 6; d = rnd.uniform(.16, .30)
        blobs.append((d * np.cos(t), d * np.sin(t), rnd.uniform(.20, .29), rnd.uniform(.25, .55)))
    depth = np.full((S, S), -9.); shade = np.ones((S, S)); cover = np.zeros((S, S))
    for x, y, r, z in blobs:
        q = ((X - x) ** 2 + (Y - y) ** 2) / r ** 2; h = np.sqrt(np.clip(1 - q, 0, 1)); zz = z + r * h
        dot = (-(X - x) / r * .50 + (Y - y) / r * .68 + h * .54)
        s = .80 + .10 * step(-.25, .25, dot) + .10 * step(.25, .75, dot)
        win = (q < 1) & (zz > depth); shade = np.where(win, s, shade); depth = np.where(win, zz, depth)
        cover = 1 - (1 - cover) * step(r * .55, r, np.sqrt(q) * r)
    shade = blur(shade, 9)
    paint(name, shade, cover * (.72 + .28 * step(-.75, .25, Y)))


def cracks(name, seed, arms):
    rnd = np.random.default_rng(seed); a = np.zeros((S, S))

    def seg(p, q, w0, w1):
        nonlocal a
        d = q - p; L = max(d @ d, 1e-9); t = np.clip(((X - p[0]) * d[0] + (Y - p[1]) * d[1]) / L, 0, 1)
        dist = np.hypot(X - p[0] - t * d[0], Y - p[1] - t * d[1]); w = w0 + (w1 - w0) * t
        a = np.maximum(a, 1 - step(w - .004, w + .004, dist))

    def arm(p, ang, length, w, depth):
        n = max(3, int(length / .17)); w0 = w
        for i in range(n):
            ang2 = ang + (1 if i % 2 else -1) * rnd.uniform(.12, .42); L = length / n * rnd.uniform(.8, 1.2)
            q = p + L * np.array([np.cos(ang2), np.sin(ang2)]); r = np.hypot(*q)
            if r > .92: q = q * .92 / r
            w1 = max(.001, w * (1 - (i + 1) / n)); seg(p, q, w0, w1)
            if depth and 0 < i < n - 1 and rnd.random() < .62:
                arm(q, ang + rnd.choice([-1, 1]) * rnd.uniform(.6, 1.0), length * .38, w1 * .75, depth - 1)
            p, w0 = q, w1
    for i in range(arms):
        arm(np.zeros(2), 2 * np.pi * (i + rnd.uniform(-.2, .2)) / arms, rnd.uniform(.78, 1.0), rnd.uniform(.060, .085), 1)
    jag = .10 + .02 * np.sign(np.sin(TH * 7 + seed)) * np.abs(np.sin(TH * 7 + seed)) ** .6
    a = np.maximum(a, 1 - step(jag - .006, jag + .004, RR))
    paint(name, np.ones((S, S)), a)


JOBS = {
    "wood": wood, "bamboo": bamboo, "brick": brick, "rubber": rubber, "concrete": concrete, "steel": steel,
    "coin_front": lambda: coin("vfx/coin_front", (-.12, -1, .12)), "coin_side": lambda: coin("vfx/coin_side", (-1.1, -1, .35)),
    "spring": spring, "feather_1": lambda: feather("vfx/feather_01", 3, 1, "FFFFFF"),
    "feather_2": lambda: feather("vfx/feather_02", 11, -1.3, "FFF6DE"),
    "ring": ring, "streaks": ring_burst, "smoke_1": lambda: smoke("vfx/smoke_puff_01", 2),
    "smoke_2": lambda: smoke("vfx/smoke_puff_02", 5), "smoke_3": lambda: smoke("vfx/smoke_puff_03", 9),
    "cracks_1": lambda: cracks("vfx/ground_cracks_01", 4, 8), "cracks_2": lambda: cracks("vfx/ground_cracks_02", 12, 6),
}
for k, f in JOBS.items():
    if ONLY and k not in ONLY: continue
    reset(); f()
