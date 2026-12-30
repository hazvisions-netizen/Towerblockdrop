"""Drop Anything! marketing art kit. 1 unit = 1 stud, Z up, characters face -Y."""
import bpy, bmesh, math, random
from mathutils import Vector as V, Matrix, Euler, Quaternion

T = Matrix.Translation
def R(x=0, y=0, z=0): return Euler([math.radians(a) for a in (x, y, z)]).to_matrix().to_4x4()
def S(k): return Matrix.Scale(k, 4)
def lin(h):
    c = [int(h[i:i+2], 16) / 255 for i in (0, 2, 4)]
    return tuple(x / 12.92 if x <= .04045 else ((x + .055) / 1.055) ** 2.4 for x in c) + (1,)

# ---------------------------------------------------------------- materials
_m = {}
def mat(name, hexc, rough=.55, metal=0, grain=0, coat=0, emit=0, vary=.0):
    if name in _m: return _m[name]
    m = bpy.data.materials.new(name); m.use_nodes = True
    n, l = m.node_tree.nodes, m.node_tree.links
    b = next(x for x in n if x.type == 'BSDF_PRINCIPLED')
    b.inputs['Base Color'].default_value = lin(hexc)
    b.inputs['Roughness'].default_value = rough
    b.inputs['Metallic'].default_value = metal
    b.inputs['Coat Weight'].default_value = coat
    b.inputs['Coat Roughness'].default_value = .12
    if emit:
        b.inputs['Emission Color'].default_value = lin(hexc)
        b.inputs['Emission Strength'].default_value = emit
    if grain or vary:
        hsv = n.new('ShaderNodeHueSaturation'); hsv.inputs['Color'].default_value = lin(hexc)
        info = n.new('ShaderNodeObjectInfo')
        mr = n.new('ShaderNodeMapRange')
        mr.inputs['To Min'].default_value = 1 - vary; mr.inputs['To Max'].default_value = 1 + vary * .8
        l.new(info.outputs['Random'], mr.inputs['Value']); l.new(mr.outputs[0], hsv.inputs['Value'])
        out = hsv.outputs['Color']
        if grain:
            tc = n.new('ShaderNodeTexCoord'); mp = n.new('ShaderNodeMapping')
            mp.inputs['Scale'].default_value = (.16, 1.7, 1.7)
            add = n.new('ShaderNodeVectorMath'); add.operation = 'ADD'
            sc = n.new('ShaderNodeMath'); sc.operation = 'MULTIPLY'; sc.inputs[1].default_value = 40
            l.new(info.outputs['Random'], sc.inputs[0])
            l.new(tc.outputs['Object'], add.inputs[0]); l.new(sc.outputs[0], add.inputs[1])
            l.new(add.outputs[0], mp.inputs['Vector'])
            nz = n.new('ShaderNodeTexNoise'); nz.inputs['Scale'].default_value = 1.6
            nz.inputs['Detail'].default_value = 2; nz.inputs['Distortion'].default_value = .5
            l.new(mp.outputs[0], nz.inputs['Vector'])
            rp = n.new('ShaderNodeValToRGB'); e = rp.color_ramp.elements
            e[0].position = .40; e[0].color = (1 - grain, 1 - grain * 1.15, 1 - grain * 1.2, 1)
            e[1].position = .52; e[1].color = (1, 1, 1, 1)
            l.new(nz.outputs[0], rp.inputs[0])
            mx = n.new('ShaderNodeVectorMath'); mx.operation = 'MULTIPLY'
            l.new(out, mx.inputs[0]); l.new(rp.outputs[0], mx.inputs[1]); out = mx.outputs[0]
        l.new(out, b.inputs['Base Color'])
    _m[name] = m; return m

def init_mats():
    _m.clear()
    for k, h in dict(wood='E8923A', oak='B9652A', pale='F7BE6B', red='E2412F', teal='1FC7A6', blue='2F8DF0', yellow='FFC21F').items():
        mat(k, h, .5, grain=.38, vary=.16)
    mat('concrete', 'DAD4C6', .8, grain=.10, vary=.06)
    mat('brick', 'E45C42', .7, grain=.18, vary=.10)
    mat('rubber', '22CDA8', .35, coat=.3)
    mat('steel', '5B9FF2', .3, .45, vary=.05)
    mat('iron', '323B4B', .4, .25, coat=.5); mat('ironface', 'B9CBE4', .25, .55)
    mat('sofa', 'E3141E', .55, coat=.12); mat('sofa2', 'F5333A', .55, coat=.12)
    mat('ball', '18224A', .08, coat=1); mat('black', '10131C', .5)
    mat('white', 'FFFFFF', .4); mat('cream', 'FFF1D6', .9); mat('dust', 'F6DDB4', 1, emit=.10)
    mat('cloud', 'FFFFFF', 1, emit=.35)
    mat('crane', 'FFC21F', .45); mat('navy', '1E3F8F', .5); mat('cred', 'D8402E', .6); mat('cblue', '2B66C9', .6)
    mat('deck', 'BFD0E2', .8); mat('sea', '18B7DA', .3); mat('stripe', 'E23B2B', .55); mat('pad', 'F1F3F6', .7)
    mat('grass', '6DBB45', .9); mat('spark', 'FFD34A', .5, emit=6); mat('streak', 'FFFFFF', .5, emit=1.2)
    for a, h in dict(cRed='E8352C', cBlue='2F86F0', cTeal='12B89A', cPurple='7A3FE0').items(): mat(a, h, .7)
    mat('hatY', 'FFC21F', .25, coat=.5); mat('hatR', 'F03A2E', .25, coat=.5); mat('hatW', 'FFFFFF', .25, coat=.5)
    mat('mouth', '5A0F18', .6); mat('tongue', 'FF6B6B', .5); mat('gold', 'FFB800', .4)
    for k, h in dict(skinA='F2B98A', skinB='8D5534', skinC='FFD0A6').items(): mat(k, h, .5)

# ---------------------------------------------------------------- mesh basics
def obj(bm, name, M, material, smooth=False):
    me = bpy.data.meshes.new(name); bm.normal_update(); bm.to_mesh(me); bm.free()
    if smooth: me.polygons.foreach_set('use_smooth', [True] * len(me.polygons))
    o = bpy.data.objects.new(name, me); bpy.context.scene.collection.objects.link(o)
    o.matrix_world = M; me.materials.append(_m[material]); return o

def prism(outline, depth, M, material, bevel=.1, seg=2, name='piece', smooth=False):
    """XY outline extruded along Z, centred."""
    bm = bmesh.new()
    vs = [bm.verts.new((x, y, -depth / 2)) for x, y in outline]
    f = bm.faces.new(vs)
    r = bmesh.ops.extrude_face_region(bm, geom=[f])
    bmesh.ops.translate(bm, verts=[v for v in r['geom'] if isinstance(v, bmesh.types.BMVert)], vec=(0, 0, depth))
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    if bevel: bmesh.ops.bevel(bm, geom=list(bm.edges), offset=bevel, segments=seg, profile=.6, affect='EDGES', clamp_overlap=True)
    return obj(bm, name, M, material, smooth)

def box(size, M, material, bevel=.1, seg=2, smooth=False, name='box'):
    x, y, z = size; x /= 2; y /= 2
    return prism([(-x, -y), (x, -y), (x, y), (-x, y)], z, M, material, bevel, seg, name, smooth)

def plank(size, M, material, jag=(0, 0), rng=random, bevel=.11):
    L, W, H = size
    def end(sign, j):
        if not j: return [(sign * L / 2, -W / 2), (sign * L / 2, W / 2)]
        n = 5; pts = []
        for i in range(n + 1):
            d = (rng.uniform(.0, .3) if i % 2 else rng.uniform(.6, 1.25)) * min(1.0, L * .25)
            pts.append((sign * (L / 2 - d), -W / 2 + W * i / n))
        return pts
    out = end(1, jag[1]) + end(-1, jag[0])[::-1]
    return prism(out, H, M, material, .05 if any(jag) else bevel, 1 if any(jag) else 2, 'plank')

def ball(r, M, material, scale=(1, 1, 1), sub=4, name='ball'):
    bm = bmesh.new(); bmesh.ops.create_icosphere(bm, subdivisions=sub, radius=r)
    bmesh.ops.scale(bm, verts=bm.verts, vec=scale); return obj(bm, name, M, material, True)

def dome(r, M, material):
    bm = bmesh.new(); bmesh.ops.create_uvsphere(bm, u_segments=40, v_segments=24, radius=r)
    bmesh.ops.delete(bm, geom=[v for v in bm.verts if v.co.z < -.01], context='VERTS')
    bmesh.ops.scale(bm, verts=bm.verts, vec=(1, .98, .9)); return obj(bm, 'dome', M, material, True)

def cyl(r1, r2, h, M, material, seg=24, smooth=True, name='cyl'):
    bm = bmesh.new(); bmesh.ops.create_cone(bm, cap_ends=True, segments=seg, radius1=r1, radius2=r2, depth=h)
    o = obj(bm, name, M, material, False)
    if smooth:
        for p in o.data.polygons: p.use_smooth = len(p.vertices) == 4
    return o

def along(a, b, roll=0):
    """Matrix centred between a and b with local X along the segment."""
    a, b = V(a), V(b); d = b - a
    return T((a + b) / 2) @ d.to_track_quat('X', 'Z').to_matrix().to_4x4() @ R(roll), d.length

def bar(a, b, w, material, bevel=.05, M=Matrix()):
    m, L = along(a, b); return box((L, w, w), M @ m, material, bevel, 1)

# ---------------------------------------------------------------- towers as editable specs
def floor_specs(z, mats, W=10, H=4, M=Matrix(), rng=random, kind='wood'):
    """One game floor: four legs, two beams, five deck planks. mats = list to pick from."""
    s = []; pick = lambda: rng.choice(mats)
    th = .8; leg = H - th - .55
    for sx in (-1, 1):
        for sy in (-1, 1):
            s.append(dict(size=(leg, 1.45, 1.45), M=M @ T((sx * (W / 2 - 1), sy * (W / 2 - 1), z + leg / 2)) @ R(0, 90), mat=pick(), t='leg'))
        s.append(dict(size=(W, 1.0, .6), M=M @ T((sx * (W / 2 - 1), 0, z + leg + .28)) @ R(0, 0, 90), mat=pick(), t='beam'))
    n = 5; pw = (W + .5) / n
    for i in range(n):
        s.append(dict(size=(W + 1 + rng.uniform(-.35, .35), pw - .1, th),
                      M=M @ T((rng.uniform(-.12, .12), -W / 2 - .25 + pw * (i + .5), z + H - th / 2)) @ R(rng.uniform(-1, 1), 0, rng.uniform(-1, 1)), mat=pick(), t='deck'))
    if kind == 'steel':
        for sy in (-1, 1):
            y = sy * (W / 2 - .7)
            for a, b in (((-W/2+1, y, z+.3), (W/2-1, y, z+leg-.1)), ((-W/2+1, y, z+leg-.1), (W/2-1, y, z+.3))):
                m, L = along(a, b); s.append(dict(size=(L, .4, .4), M=M @ m, mat='steel', t='brace'))
    return s

def tower_specs(floors, M=Matrix(), rng=random, z0=0, W=10):
    s = []
    for i, f in enumerate(floors):
        mats = f if isinstance(f, (list, tuple)) else [f]
        s += floor_specs(z0 + i * 4, mats, W=W, M=M, rng=rng, kind='steel' if mats[0] == 'steel' else 'wood')
    return s

def explode(specs, origin, radius, strength, rng, up=.35, spin=60, brk=.5, bias=(0, 0, 0)):
    """Push pieces away from the impact; near pieces travel further, tumble and may snap."""
    o = V(origin); out = []
    for s in specs:
        c = s['M'].to_translation(); d = c - o; k = math.exp(-(d.length / radius) ** 2)
        if k < .04: out.append(s); continue
        parts = [s]; L, W, H = s['size']
        if k > .25 and L > 4 and rng.random() < brk:
            cut = rng.uniform(.35, .65); a, b = L * cut, L * (1 - cut)
            parts = [dict(s, size=(a + .5, W, H), M=s['M'] @ T((-L / 2 + a / 2, 0, 0)), jag=(0, 1)),
                     dict(s, size=(b + .5, W, H), M=s['M'] @ T((L / 2 - b / 2, 0, 0)), jag=(1, 0))]
        for p in parts:
            c = p['M'].to_translation(); d = c - o
            dirn = (d.normalized() + V((rng.uniform(-.35, .35), rng.uniform(-.35, .35), rng.uniform(-.2, .35) + up)) + V(bias)).normalized()
            q = Quaternion(V((rng.uniform(-1, 1), rng.uniform(-1, 1), rng.uniform(-1, 1))).normalized(), math.radians(spin * k * rng.uniform(.5, 1.5)))
            nc = c + dirn * strength * k * rng.uniform(.6, 1.35)
            rot = (q @ p['M'].to_quaternion()).to_matrix().to_4x4()
            out.append(dict(p, M=T(nc) @ rot))
    return out

def clear(specs, c, rx, rz, rng, y=1.5):
    """Art-direct: slide pieces that would hide the payload out to an ellipse around it."""
    out = []
    for s in specs:
        p = s['M'].to_translation(); dx, dz = p.x - c[0], p.z - c[2]; q = math.hypot(dx / rx, dz / rz)
        if p.y < c[1] + y and q < 1:
            f = rng.uniform(1.0, 1.22) / max(q, .15)
            s = dict(s, M=T((dx * f - dx, 0, dz * f - dz)) @ s['M'])
        out.append(s)
    return out

def unhide(specs, A, allow=1.9, push=16):
    """Camera test: any piece covering the payload above local height `allow` slides behind it.
    Call after the camera and the payload exist."""
    sc = bpy.context.scene; bpy.context.view_layer.update(); dg = bpy.context.evaluated_depsgraph_get()
    cam = sc.camera.matrix_world.to_translation(); inv = A.inverted(); out = []
    for s in specs:
        L, W, H = s['size']; hide = False
        for i in range(9):
            for w in (-.5, 0, .5):
                p = s['M'] @ V((L * (i / 8 - .5), W * w, 0)); r = (p - cam)
                hit, loc, _, _, ob, _ = sc.ray_cast(dg, p, r.normalized())
                if hit and ob.name.startswith('payload') and (inv @ loc).z > allow: hide = True
        if hide:
            r = (s['M'].to_translation() - cam).normalized(); s = dict(s, M=T(r * push) @ s['M'])
        out.append(s)
    return out

def build(specs, rng=random):
    for s in specs:
        plank(s['size'], s['M'], s['mat'], s.get('jag', (0, 0)), rng)
        if s['mat'] == 'steel' and s['t'] == 'deck':
            for e in (-1, 1): cyl(.24, .2, .2, s['M'] @ T((e * (s['size'][0] / 2 - .7), 0, s['size'][2] / 2 + .08)), 'ironface', 8, False)

def shards(origin, n, rmin, rmax, mats, rng, up=.3, size=(.4, 1.4)):
    for _ in range(n):
        d = V((rng.gauss(0, 1), rng.gauss(0, 1), rng.gauss(0, 1) + up)).normalized() * rng.uniform(rmin, rmax)
        L = rng.uniform(*size)
        plank((L, L * rng.uniform(.25, .6), L * rng.uniform(.2, .4)), T(V(origin) + d) @ R(*[rng.uniform(0, 360) for _ in range(3)]), rng.choice(mats), (1, 1), rng)

def rubble(M, n, r, h, mats, rng):
    for i in range(n):
        a = rng.uniform(0, 6.283); q = r * math.sqrt(rng.random()); z = h * (1 - q / r) * rng.uniform(.2, 1) + .4
        L = rng.uniform(2.5, 8.5); j = rng.choice([(0, 1), (1, 0), (1, 1)])
        plank((L, rng.uniform(1.2, 2), .8), M @ T((q * math.cos(a), q * math.sin(a), z)) @ R(rng.uniform(-25, 25), rng.uniform(-32, 32), rng.uniform(0, 360)), rng.choice(mats), j, rng)

# ---------------------------------------------------------------- payloads
def loft(rings, M, material, bevel=.12, smooth=False):
    bm = bmesh.new(); rs = [[bm.verts.new(p) for p in r] for r in rings]; n = len(rs[0])
    for a, b in zip(rs, rs[1:]):
        for i in range(n): bm.faces.new((a[i], a[(i + 1) % n], b[(i + 1) % n], b[i]))
    bm.faces.new(rs[0]); bm.faces.new(rs[-1]); bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    if bevel:
        es = [e for e in bm.edges if e.calc_face_angle(0) > .5]
        bmesh.ops.bevel(bm, geom=es, offset=bevel, segments=2, profile=.6, affect='EDGES', clamp_overlap=True)
    return obj(bm, 'payload', M, material, smooth)

def anvil(M):
    """About 13 long, 9 tall, origin at the middle of the foot."""
    rect = lambda z, x, y, ox=0: [(ox - x, -y, z), (ox + x, -y, z), (ox + x, y, z), (ox - x, y, z)]
    loft([rect(0, 4.1, 2.7), rect(1.3, 4.1, 2.7), rect(2.1, 2.9, 1.9), rect(3.2, 2.1, 1.45), rect(4.2, 2.3, 1.55), rect(5.1, 3.6, 2.1), rect(5.5, 3.9, 2.2)], M, 'iron', .16)
    box((8.4, 4.6, 2.7), M @ T((.3, 0, 6.7)), 'iron', .22, name='payload')
    box((8.0, 4.2, .35), M @ T((.3, 0, 8.12)), 'ironface', .12, name='payload')
    rings = []
    for i in range(9):
        t = i / 8; x = -3.7 - 5.2 * t; w = 2.0 * (1 - t) ** .75 + .16; h = 1.25 * (1 - t) ** .8 + .14; cz = 6.75 + .85 * t ** 1.4
        rings.append([(x, w * math.cos(a), cz + h * math.sin(a)) for a in [k * math.tau / 20 for k in range(20)]])
    loft(rings, M, 'iron', 0, True)

def sofa(M):
    """12 wide, origin bottom centre, front faces -Y."""
    rb = lambda s, p, m='sofa', b=.55, r=(0, 0, 0): box(s, M @ T(p) @ R(*r), m, b, 5, True)
    rb((11, 5.4, 1.7), (0, 0, 1.6)); rb((11, 1.8, 5.2), (0, 2.2, 3.7), r=(-7, 0, 0))
    for s in (-1, 1):
        rb((2.0, 5.9, 3.9), (s * 5.6, -.1, 2.6), b=.85)
        rb((4.5, 4.5, 1.35), (s * 2.3, -.75, 3.0), 'sofa2', .5)
        rb((4.4, 1.3, 3.3), (s * 2.3, .95, 4.9), 'sofa2', .55, (-9, 0, 0))
        ball(.2, M @ T((s * 2.3, .25, 5.0)), 'sofa', sub=2)
        for y in (-2, 2): cyl(.3, .45, .95, M @ T((s * 5.2, y, .35)), 'oak', 12)

def bowling(M, r=4):
    ball(r, M, 'ball', sub=5)
    for a, b in ((-14, 10), (14, 10), (0, -16)):
        d = R(b, 0, a).to_3x3() @ V((0, -1, 0))
        cyl(r * .125, r * .125, .1, M @ T(d * (r - .02)) @ d.to_track_quat('Z', 'Y').to_matrix().to_4x4(), 'black', 24)

# ---------------------------------------------------------------- characters
def person(M, skin='skinA', shirt='blue', pants='navy', hat='yellow', face='shock', arms=None, legs=None, hair=None, look=(0, .04), turn=0):
    for s, pose in zip((-1, 1), legs or [((-.5, 0, .95), (-.5, 0, 0)), ((.5, 0, .95), (.5, 0, 0))]):
        k, f = V(pose[0]), V(pose[1]); hip = V((s * .5, 0, 1.95))
        for a, b in ((hip, k), (k, f + V((0, 0, .3)))):
            m, L = along(a, b); box((L + .3, .92, .92), M @ m, pants, .16, 3, True)
        box((1.0, 1.4, .5), M @ T(f + V((0, -.2, .25))), 'black', .18, 3, True)
    box((2.0, 1.1, 2.0), M @ T((0, 0, 2.9)), shirt, .2, 3, True)
    for x in (-.55, .55): box((.36, 1.18, 1.9), M @ T((x, 0, 2.92)), 'gold', .08, 2, True)   # hi-vis straps
    box((2.06, 1.18, .3), M @ T((0, 0, 2.35)), 'white', .08, 2, True)
    arms = arms or [((-1.7, -.2, 2.7), (-1.6, -.7, 1.9)), ((1.7, -.2, 2.7), (1.6, -.7, 1.9))]
    for s, (e, h) in zip((-1, 1), arms):
        sh, e, h = V((s * 1.3, 0, 3.55)), V(e), V(h)
        m, L = along(sh, e); box((L + .5, .82, .82), M @ m, shirt, .2, 3, True)
        m, L = along(e, h); box((L + .35, .74, .74), M @ m, skin, .2, 3, True)
        ball(.52, M @ T(h), skin, (1, .9, 1), 3)
    H = M @ T((0, 0, 4.0)) @ (R(-10) if face in ('panic', 'joy') else R(0)) @ T((0, 0, .95)) @ R(0, 0, turn)
    box((1.95, 1.75, 1.85), H, skin, .42, 6, True)
    F = lambda x, z, y=-.86: H @ T((x, y, z))
    if face == 'joy':
        for s in (-1, 1):
            for i in range(25):
                a = math.pi * (i / 24); ball(.07, F(s * .42 + .22 * math.cos(a), .14 + .24 * math.sin(a), -.9), 'black', sub=2)
        out = [(.52 * math.cos(math.pi + math.pi * i / 14), .6 * math.sin(math.pi + math.pi * i / 14)) for i in range(15)]
        prism(out, .1, F(0, -.12, -.87) @ R(90), 'mouth', .02, 1)
        box((.86, .14, .15), F(0, -.2, -.9), 'white', .04, 2, True); ball(.24, F(0, -.52, -.88), 'tongue', (1, .25, .6), 3)
    else:
        big = 1.15 if face == 'panic' else 1
        for s in (-1, 1):
            ball(.3 * big, F(s * .42, .16), 'white', (.95, .28, 1.2), 4)
            ball(.13, F(s * .42 + look[0], .16 + look[1], -.94), 'black', (1, .4, 1.1), 3)
            box((.5, .12, .13), F(s * .44, .68, -.88) @ R(0, s * 14), 'black', .04, 2, True)
        w, hh = (.34, .36) if face == 'panic' else (.24, .28)
        ball(1, F(0, -.52, -.85), 'mouth', (w, .08, hh), 4); ball(1, F(0, -.68, -.89), 'tongue', (w * .6, .06, hh * .38), 3)
    if hair:
        box((2.12, 1.95, .75), H @ T((0, .08, .85)), hair, .3, 4, True); box((2.1, .7, 1.5), H @ T((0, .72, .3)), hair, .25, 4, True)
        for i in range(4): box((.55, .5, .6), H @ T((-.75 + i * .5, -.82, .72)) @ R(0, 20 - i * 12), hair, .15, 3, True)
    if hat:
        dome(1.2, H @ T((0, .05, .62)), hat); cyl(1.32, 1.27, .16, H @ T((0, -.12, .62)), hat, 32)
        dome(1.2, H @ T((0, .05, .62)) @ Matrix.Diagonal((.17, 1.07, 1.1, 1)), hat)

# ---------------------------------------------------------------- environment
def pad(M):
    box((15, 15, 1), M @ T((0, 0, -.5)), 'pad', .12)
    for i in range(10):
        for a in (0, 90, 180, 270):
            box((1.52, .5, .9), M @ R(0, 0, a) @ T((-6.84 + i * 1.52, -7.6, -.5)), 'stripe' if i % 2 else 'white', .04, 1)

def crane(M, h=30, reach=12):
    w = 1.2
    for x in (-w, w):
        for y in (-w, w): bar((x, y, 0), (x, y, h), .42, 'crane', M=M)
    n = int(h / 3)
    for i in range(n):
        z, z2 = i * h / n, (i + 1) * h / n; s = 1 if i % 2 else -1
        for y in (-w, w): bar((-w * s, y, z), (w * s, y, z2), .26, 'crane', M=M)
        for x in (-w, w): bar((x, -w * s, z), (x, w * s, z2), .26, 'crane', M=M)
    for y in (-w, w):
        for zz in (0, 1.9): bar((-3, y, h + zz), (reach, y, h + zz), .42, 'crane', M=M)
        for i in range(6):
            a, b = -3 + i * (reach + 3) / 6, -3 + (i + 1) * (reach + 3) / 6
            bar((a, y, h), (b, y, h + 1.9), .24, 'crane', M=M)
    box((3.6, 3.6, 4), M @ T((0, 0, 1.5)), 'navy', .2); box((3.4, 3, 1.8), M @ T((reach - 1, 0, h - 1.2)), 'navy', .2)
    cyl(.1, .1, 4, M @ T((reach - 1, 0, h - 4)), 'black', 8)

def container(M, material):
    box((12, 5, 5), M @ T((0, 0, 2.5)), material, .1)
    for i in range(12): box((.45, 5.3, 4.3), M @ T((-5.5 + i, 0, 2.5)), material, .06, 1)

def puff(center, r, material, rng, n=9, flat=1, spread=1, voxel=None):
    """Chunky cartoon cloud: fused spheres."""
    bm = bmesh.new()
    for i in range(n):
        a = rng.uniform(0, 6.283); q = rng.uniform(.15, 1) * r * spread if i else 0
        rr = r * (rng.uniform(.42, .72) if n < 12 else rng.uniform(.13, .40)) * (1 - .3 * q / (r * spread + 1e-6))
        bmesh.ops.create_icosphere(bm, subdivisions=3, radius=rr, matrix=T((q * math.cos(a), q * math.sin(a) * .7, rng.uniform(-.25, .4) * r * flat * (1 if n < 12 else 1.8))))
    o = obj(bm, 'puff', T(center), material, True)
    m = o.modifiers.new('r', 'REMESH'); m.mode = 'VOXEL'; m.voxel_size = voxel or r / 14; m.use_smooth_shade = True
    m = o.modifiers.new('s', 'SMOOTH'); m.iterations = 5; m.factor = .6
    if n >= 12:
        tx = bpy.data.textures.get('dust') or bpy.data.textures.new('dust', 'CLOUDS'); tx.noise_scale = r * .22
        m = o.modifiers.new('d', 'DISPLACE'); m.texture = tx; m.strength = r * .16; m.texture_coords = 'GLOBAL'
    return o

def yard(clouds=True, rng=random, cranes=(), z=-1):
    bm = bmesh.new(); bmesh.ops.create_grid(bm, x_segments=1, y_segments=1, size=1200); obj(bm, 'sea', T((0, 0, z - 4)), 'sea')
    box((190, 90, 4), T((0, 12, z - 2)), 'deck', .3)
    for i, x in enumerate((-70, -52, -34, 34, 52, 70)): container(T((x, 46, z)) @ R(0, 0, rng.uniform(-4, 4)), ('cred', 'cblue')[i % 2])
    for x, y, h, rz in cranes: crane(T((x, y, z)) @ R(0, 0, rz), h)

# ---------------------------------------------------------------- scene, light, camera, render
def reset():
    bpy.ops.wm.read_factory_settings(use_empty=True); init_mats()
    sc = bpy.context.scene; sc.render.engine = 'CYCLES'
    p = bpy.context.preferences.addons['cycles'].preferences
    for t in ('OPTIX', 'CUDA'):
        try: p.compute_device_type = t; break
        except TypeError: pass
    p.get_devices(); gpu = False
    for d in p.devices: d.use = d.type != 'CPU'; gpu |= d.use
    sc.cycles.device = 'GPU' if gpu else 'CPU'; print('DEVICE', sc.cycles.device)
    return sc

def sky(top, bottom, strength=1.0, amb='9CC8FF', amb_s=.8, side=None, lo=.08):
    """Camera sees a stylised gradient, the scene is lit by a soft ambient colour."""
    w = bpy.data.worlds.new('sky'); bpy.context.scene.world = w; w.use_nodes = True
    n, l = w.node_tree.nodes, w.node_tree.links; n.clear()
    tc = n.new('ShaderNodeTexCoord'); sp = n.new('ShaderNodeSeparateXYZ'); rp = n.new('ShaderNodeValToRGB')
    l.new(tc.outputs['Window'], sp.inputs[0]); l.new(sp.outputs['X' if side else 'Y'], rp.inputs[0])
    e = rp.color_ramp.elements; e[0].color = lin(bottom); e[1].color = lin(top); e[0].position = lo; e[1].position = .95
    if side: e[0].position, e[1].position = side
    a, b, mx = n.new('ShaderNodeBackground'), n.new('ShaderNodeBackground'), n.new('ShaderNodeMixShader')
    a.inputs[0].default_value = lin(amb); a.inputs[1].default_value = amb_s; b.inputs[1].default_value = strength
    lp = n.new('ShaderNodeLightPath'); o = n.new('ShaderNodeOutputWorld')
    l.new(rp.outputs[0], b.inputs[0]); l.new(lp.outputs['Is Camera Ray'], mx.inputs[0])
    l.new(a.outputs[0], mx.inputs[1]); l.new(b.outputs[0], mx.inputs[2]); l.new(mx.outputs[0], o.inputs[0])

def light(kind, pos, target, energy, color, size=1):
    d = bpy.data.lights.new(kind, kind); d.energy = energy; d.color = lin(color)[:3]
    if kind == 'SUN': d.angle = math.radians(size)
    elif kind == 'AREA': d.size = size; d.shape = 'DISK'
    else: d.shadow_soft_size = size
    o = bpy.data.objects.new(kind, d); bpy.context.scene.collection.objects.link(o)
    o.matrix_world = T(pos) @ (V(target) - V(pos)).to_track_quat('-Z', 'Y').to_matrix().to_4x4(); o.visible_camera = False
    return o

def camera(pos, target, lens, roll=0, focus=None, fstop=0):
    c = bpy.data.cameras.new('cam'); c.lens = lens; c.clip_end = 3000
    o = bpy.data.objects.new('cam', c); bpy.context.scene.collection.objects.link(o); bpy.context.scene.camera = o
    o.matrix_world = T(pos) @ (V(target) - V(pos)).to_track_quat('-Z', 'Y').to_matrix().to_4x4() @ R(0, 0, roll)
    if focus: c.dof.use_dof = True; c.dof.focus_distance = (V(focus) - V(pos)).length; c.dof.aperture_fstop = fstop
    return o

def grade(src, dst, halve=False, contrast=.16, sat=1.10, vig=.10):
    """Light finishing: S-curve, saturation, corner falloff, 2x2 downsample for the icon."""
    import numpy as np
    im = bpy.data.images.load(src, check_existing=False); w, h = im.size
    a = np.empty(w * h * 4, np.float32); im.pixels.foreach_get(a); a = a.reshape(h, w, 4)[..., :3]
    a = np.clip(a, 0, 1); a = a + contrast * (a * a * (3 - 2 * a) - a) * 2
    g = (a @ np.array([.2126, .7152, .0722], np.float32))[..., None]; a = g + (a - g) * sat
    y, x = np.mgrid[-1:1:h * 1j, -1:1:w * 1j]; a = a * (1 - vig * np.clip((x * x + y * y) / 2, 0, 1) ** 1.5)[..., None]
    if halve: a = (a[::2, ::2] + a[1::2, ::2] + a[::2, 1::2] + a[1::2, 1::2]) / 4; h //= 2; w //= 2
    o = bpy.data.images.new('graded', w, h, alpha=False)
    b = np.ones((h, w, 4), np.float32); b[..., :3] = np.clip(a, 0, 1)
    o.pixels.foreach_set(b.ravel()); o.filepath_raw = dst; o.file_format = 'PNG'; o.save()
    bpy.data.images.remove(im); bpy.data.images.remove(o)

def render(path, w, h, pct, samples, exposure=0, gamma=1):
    sc = bpy.context.scene; r = sc.render
    r.resolution_x, r.resolution_y, r.resolution_percentage = w, h, pct
    r.image_settings.file_format = 'PNG'; r.image_settings.color_mode = 'RGB'; r.filepath = path
    c = sc.cycles; c.samples = samples; c.use_denoising = True; c.max_bounces = 5; c.use_adaptive_sampling = True; c.sample_clamp_indirect = 4
    try: c.denoiser = 'OPENIMAGEDENOISE'
    except TypeError: pass
    for vt in ('Khronos PBR Neutral', 'Standard'):
        try: sc.view_settings.view_transform = vt; break
        except TypeError: pass
    sc.view_settings.exposure = exposure; sc.view_settings.gamma = gamma
    bpy.ops.render.render(write_still=True)
