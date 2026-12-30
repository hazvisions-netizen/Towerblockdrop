"""blender -b --factory-startup --python scenes.py -- <outdir> <draft|final> [scene ...]"""
import sys, os, random, time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from kit import *
import kit, bpy

WOOD = ['wood', 'wood', 'oak', 'pale']

def icon():
    rng = random.Random(4); I = (0, 0, 13)
    sky('1E93FF', 'CDF5FF', amb='B5D3FF', amb_s=.85)
    fl = [['blue'], ['yellow', 'wood'], ['red'], ['wood', 'pale']]
    camera((-6, -30, 6), (.3, 0, 13.9), 38, roll=-4)
    A = T((1.0, -2, 10.6)) @ R(6, 22, 12) @ S(1.55); c = A @ V((-.6, 0, 5))
    s = explode(tower_specs(fl, rng=rng, W=13), I, 5.8, 6, rng, up=-.05, spin=60, bias=(0, -.2, 0)); anvil(A)
    build(unhide(clear(s, c, 9.5, 8.0, rng), A), rng)
    for x, z, r in ((-7, 11, 4.4), (7.5, 11, 4.4), (0, 10, 5)): puff((x, 8, z), r, 'dust', rng, 60, .8, 1.1, .25)
    for p, r, L, m, j in (((-10.2, -5, 11.5), (15, -38, 20), 6, 'yellow', (0, 1)), ((10.6, -5, 10.0), (20, 40, -15), 6, 'wood', (1, 0)),
                          ((11.2, -2, 15.0), (30, -35, 10), 4.6, 'red', (1, 0)), ((-9.6, -4, 6.4), (10, 30, 15), 4.6, 'pale', (0, 1))):
        plank((L, 2.0, 1.0), T(p) @ R(*r), m, j, rng)
    light('SUN', (-16, -26, 26), (0, 0, 10), 4.4, 'FFF3DC', 3)
    light('AREA', (18, 10, 26), (0, 0, 17), 12000, 'FFB04A', 9); light('POINT', (0, -6, 10.5), (0, 0, 0), 2500, 'FF9A2E', 1.5)
    light('AREA', (-20, -14, 30), (0, 0, 17), 7000, 'E4EEFF', 7)
    return 512, 512

def t1():
    rng = random.Random(11); I = (0, 0, 23)
    sky('2A9BFF', 'DDF7FF', amb='B5D3FF', amb_s=.8)
    camera((-7, -44, 6), (.6, 0, 21.2), 26, roll=5)
    yard(rng=rng, cranes=[(-46, 34, 44, 0), (44, 40, 48, 180)]); pad(Matrix())
    fl = [WOOD, WOOD, ['red', 'wood'], WOOD, ['yellow', 'pale'], WOOD, WOOD, WOOD]
    A = T((1.6, -2.5, 16.2)) @ R(8, 19, 12) @ S(1.85); c = A @ V((-.6, 0, 5))
    s = explode(tower_specs(fl, rng=rng), I, 8.6, 13, rng, up=-.1, spin=95, brk=.6, bias=(0, -.3, 0)); anvil(A); build(unhide(clear(s, c, 13, 10.5, rng), A, .4, 20), rng)
    for x, y, z, r in ((-11, 7, 18, 7), (12, 7, 18, 7), (0, 7, 17, 6), (-18, 10, 24, 6), (20, 10, 24, 6), (2, 13, 28, 8)): puff((x, y, z), r, 'dust', rng, 64, .8, 1.1, .3)
    for p, r, L, m in (((-14, -22, 15), (20, 35, 38), 7, 'wood'), ((11.5, -25, 14), (-30, 20, -42), 6.5, 'pale'), ((14.5, -16, 32), (40, -30, 25), 6, 'red')):
        plank((L, 1.9, .8), T(p) @ R(*r), m, (0, 1), rng)
    shards(I, 34, 15, 24, WOOD + ['yellow'], rng, size=(.8, 2.2))
    light('SUN', (-20, -30, 36), (0, 0, 15), 4.4, 'FFF1D6', 2)
    light('AREA', (26, 14, 40), (0, 0, 26), 22000, 'FFA640', 11); light('POINT', (0, -8, 16), (0, 0, 0), 4500, 'FF9A2E', 2); light('AREA', (-26, -16, 40), (0, 0, 24), 13000, 'E4EEFF', 9)
    return 1920, 1080

def t2():
    rng = random.Random(7)
    sky('FFC52E', '1C86F5', 1.2, amb='CFDCFF', amb_s=.8, side=(.46, .57))
    camera((0, -40, 9.5), (0, 0, 10), 26)
    yard(rng=rng, cranes=[(-42, 34, 44, 0), (44, 34, 44, 180)])
    A, B = T((-12.5, 0, 0)), T((12.5, 0, 0)); pad(A); pad(B)
    # both towers are legal under the 150 budget: 6 wood = 60, steel+steel+concrete+wood = 145
    AA = A @ T((.2, -2, 11.0)) @ R(8, 26, 10) @ S(1.1); c = AA @ V((-.6, 0, 5))
    s = explode(tower_specs([WOOD] * 6, A, rng), (-12.5, 0, 15), 8, 9, rng, up=-.1, spin=90, brk=.6, bias=(-.25, -.2, 0)); anvil(AA); build(unhide(clear(s, c, 8.3, 7, rng), AA), rng)
    for x, z, r in ((-21, 11, 4.6), (-5.5, 10, 4), (-13, 9, 5)): puff((x, 5.5, z), r, 'dust', rng, 60, .8, 1.1, .25)
    shards((-12.5, 0, 14), 22, 10, 14, WOOD, rng, size=(.8, 1.8))
    s = tower_specs(['steel', 'steel', 'concrete'], B, rng); BB = B @ T((.4, -.5, 12.3)) @ R(0, -7, -14) @ S(1.1)
    top = explode(floor_specs(12, WOOD, M=B, rng=rng), (12.5, 0, 15), 7, 3.2, rng, up=-.15, spin=45, brk=.8)
    anvil(BB); build(s + unhide(clear(top, BB @ V((-.6, 0, 5.5)), 7.6, 4.8, rng), BB, 2.4), rng)
    person(T((-5.4, -15.5, -.6)) @ R(0, 0, 18) @ S(1.35), 'skinC', 'cRed', 'navy', None, 'panic', [((-2.0, -.3, 4.5), (-1.3, -.4, 5.6)), ((2.0, -.3, 4.5), (1.3, -.4, 5.6))], hair='oak')
    person(T((5.0, -15.5, -.6)) @ R(0, 0, -16) @ S(1.35), 'skinB', 'cBlue', 'navy', 'hatW', 'joy', [((-2.1, -.1, 4.3), (-2.3, -.2, 5.9)), ((2.1, -.1, 4.3), (2.3, -.2, 5.9))])
    light('SUN', (-10, -30, 30), (0, 0, 8), 4.2, 'FFF5E2', 3)
    light('AREA', (-32, 16, 26), (-12, 0, 12), 12000, '8FD2FF', 10); light('AREA', (34, 16, 28), (12, 0, 12), 14000, 'FFB84A', 10)
    return 1920, 1080

def t3():
    rng = random.Random(21)
    sky('FFB60A', 'FFE680', 1.25, amb='E6F0FF', amb_s=.9)
    yard(rng=rng, cranes=[(40, 44, 46, 180)]); P = T((6.6, -3, 0)); pad(P)
    build(tower_specs([['steel'], ['rubber'], ['wood', 'pale']], P, rng), rng)
    sofa(T((6.0, 0, 17.2)) @ R(26, 13, 12) @ S(1.95))
    person(T((-9.2, -19, 1.2)) @ R(-4, 0, 30) @ S(1.75), 'skinA', 'cTeal', 'navy', 'hatW', 'panic', [((-2.1, -.4, 4.4), (-1.4, -.8, 5.3)), ((2.1, -.4, 4.4), (1.4, -.8, 5.3))], look=(.13, .17), turn=14)
    for i in range(7):
        cyl(.0, .22, 9, T((-6 + i * 4, 8, 33 + rng.uniform(-2, 3))) @ R(-6, 6), 'streak', 8)
    light('SUN', (-18, -34, 26), (0, 0, 10), 4.4, 'FFF6E6', 2.5); light('AREA', (26, 12, 36), (6, -6, 20), 12000, 'FFFFFF', 9)
    camera((-3, -38, 6), (1.2, 0, 16.2), 24, roll=-5)
    return 1920, 1080

def t4():
    rng = random.Random(33); mix = WOOD + ['red', 'teal', 'yellow', 'concrete']
    sky('7B4BE8', 'FFB45A', 1.25, amb='B4AEF5', amb_s=.85, lo=.46)
    yard(rng=rng, cranes=[(-60, 44, 34, 0), (52, 48, 34, 180)]); pad(Matrix())
    build(tower_specs(['steel'], rng=rng), rng)
    for x, y, t in ((-4, 3.9, -6), (4, 4, 9), (4.1, -3.9, -12), (-4, -3.9, 7)):
        plank((2.6, 1.4, 1.4), T((x, y, 5)) @ R(0, -90 + t), 'red', (0, 1), rng)
    rubble(T((0, 1, 0)), 26, 11, 1.2, mix, rng)
    bowling(T((2.9, 1.6, 7.6)) @ R(12, 0, 0), 3.6)
    person(T((-1.7, -1.8, 4.0)) @ R(0, 0, 4) @ S(1.4), 'skinB', 'cTeal', 'navy', 'hatY', 'joy', [((-2.1, -.1, 4.4), (-2.5, -.2, 6.0)), ((2.1, -.1, 4.4), (2.5, -.2, 6.0))], [((-.8, -.5, 1.1), (-.95, .1, .1)), ((.8, -.3, 1.0), (1.1, 0, 0))])
    for x, y in ((-19, 12), (21, 13), (44, 20), (-42, 24)):
        pad(T((x, y, 0))); rubble(T((x, y, 0)), 46, 8.5, 4.5, mix, rng); bowling(T((x + 1.5, y - 2, 4.8)) @ R(10, 0, x), 3.6)
        for q in (-1, 1): plank((7, 1.6, 1.4), T((x + q * 4, y + 3, 4)) @ R(0, -90 + q * 16), rng.choice(mix), (0, 1), rng)
    for x, y, r in ((-10, -11, 30), (10, -12, -25)): plank((6, 1.8, .8), T((x, y, -.4)) @ R(6, 5, r), 'wood', (0, 1), rng)
    light('SUN', (30, 34, 20), (0, 0, 5), 5, 'FFB25A', 1.5); light('AREA', (-16, -28, 18), (0, 0, 8), 15000, 'FFE2C2', 11)
    camera((-6, -24, 6.2), (.6, 0, 6.6), 24, roll=3)
    return 1920, 1080
ALL = dict(icon=icon, t1=t1, t2=t2, t3=t3, t4=t4)
if __name__ == '__main__':
    a = sys.argv[sys.argv.index('--') + 1:]; out, mode, names = a[0], a[1], a[2:] or list(ALL)
    os.makedirs(out, exist_ok=True); fin = mode == 'final'
    for n in names:
        t = time.time(); reset(); w, h = ALL[n]()
        sq = w == h
        if fin: bpy.context.scene.render.resolution_x = w; bpy.context.scene.render.resolution_y = h
        render(os.path.join(out, n + '.png'), w * (2 if sq else 1), h * (2 if sq else 1), 100 if fin else 50, 256 if fin else 32)
        grade(os.path.join(out, n + '.png'), os.path.join(out, n + '_graded.png'), sq)
        if fin: bpy.ops.wm.save_as_mainfile(filepath=os.path.join(out, n + '.blend'), compress=True)
        print('DONE', n, round(time.time() - t, 1), 's', flush=True)
