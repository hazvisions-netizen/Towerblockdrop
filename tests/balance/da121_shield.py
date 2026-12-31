"""DA-121 Shield Floor balance check.
Port of Damage.luau with the optional shield argument (damage_shield), checked against the DA-066 port,
then Scoring-order matchups: best free (unshielded) DA-066 builds vs the boosted baseline build.
Usage (repo root): python -I tests/balance/da121_shield.py [--spend=X] [--pct=P]
  --spend  share of the break energy spend the held floor takes (1.0 = as written in Damage.luau)
  --pct    rank percentile of the baseline build (0.5 = median)
Stacks are bottom first. Materials and objects come from da066_stacks.py (Materials.luau DA-090 candidate).
High Rise uses a seeded random sample (not exhaustive) for the baseline and the guarantee check."""
import sys, os, math, random, bisect
from multiprocessing import Pool
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
import da066_stacks as S
import da066_exact as X

MAT, OBJ, SHIELD_HP = S.MAT, S.OBJ, 8
SPEND = float(next((a.split('=')[1] for a in sys.argv if a.startswith('--spend=')), 1.0))
PCT = float(next((a.split('=')[1] for a in sys.argv if a.startswith('--pct=')), 0.5))
MODES = [('Standard', 150, 8), ('Tight', 120, 6), ('High Rise', 200, 12)]
SAMPLE, SEED = 100000, 121
ABBR = {'Wood': 'Woo', 'Bamboo': 'Bam', 'Brick': 'Bri', 'Rubber': 'Rub', 'Concrete': 'Con', 'Steel': 'Ste'}


def damage_shield(stack, obj, shield=None, spend=None, fixed_hp=False):
    """Line-by-line port of Damage.luau (DA-121). shield = Lua floor index (1 = bottom) or None.
    spend=1.0 is the code as written. fixed_hp=True replaces health+= with health= in the shield branch (not applied).
    Returns (alive, hp, held)."""
    if spend is None: spend = SPEND
    _, mass, strength, area, height = obj
    energy = strength * math.sqrt(height / 15)
    load = 0; alive = len(stack); health = 0; used = {}; held = False
    for i in range(len(stack), 0, -1):
        kind = stack[i - 1]; st, sk, w, fade = MAT[kind]
        soak = sk * (fade or 1) ** used.get(kind, 0)
        used[kind] = used.get(kind, 0) + 1
        focus = .65 if kind == 'Brick' else .24
        pressure = energy * (1 + focus * (1 / area - 1))
        support = load * (.94 if kind == 'Rubber' else .31)
        stress = (pressure + support) / st
        if stress >= 1 and i == shield and not held:
            held = True
            if alive >= i: alive = i
            health = SHIELD_HP if fixed_hp else health + SHIELD_HP
            energy = max(0, energy - spend * (st * .48 + soak * .75) / math.sqrt(mass) + load * .08)
            load = 0
        elif stress >= 1:
            alive = i - 1; health = 0
            energy = max(0, energy - (st * .48 + soak * .75) / math.sqrt(mass) + load * .08)
            load = 0
        else:
            health += S.rnd(100 * (1 - stress * .72))
            energy = max(0, energy * .76 - soak); load += w
    return alive, health, held


def key(alive, hp, budget, stack):
    """Scoring order as one int: survivors, then HP, then cheaper (more credits left)."""
    return (alive * 10000 + hp) * 1000 + budget - S.cost(stack)


def short(stack):
    return '-'.join(ABBR[k] for k in stack)


def all_towers(budget, L):
    M = X.mkM(); st, t, credit, rub, d = X.start(M, .5, budget, ())
    out = []
    def visit(t, credit, st, d): out.append(tuple(t[::-1]))
    X.walk(M, .5, L, t, credit, st, rub, d, visit)
    return out


def sample_towers(budget, L, n):
    rng = random.Random(SEED); out = []
    while len(out) < n:
        target = rng.randint(1, L); st = []; credit = budget
        while len(st) < target:
            ok = [k for k in S.COST if S.COST[k] <= credit]
            if not ok: break
            k = rng.choice(ok); st.append(k); credit -= S.COST[k]
        if st: out.append(tuple(st))
    return out


# ---- workers (module level for multiprocessing) ----
def check_worker(stacks):
    """shield=None port vs the DA-066 no-shield port: returns (rows, mismatches)."""
    bad = 0
    for st in stacks:
        for o in OBJ:
            if damage_shield(st, o)[:2] != S.damage(st, o): bad += 1
    return len(stacks) * 6, bad


def keys_worker(args):
    stacks, budget = args
    return [tuple(key(*damage_shield(st, o)[:2], budget, st) for o in OBJ) for st in stacks]


def guar_worker(stacks):
    """Returns (max payloads kept with all floors over shield floors, builds keeping all 6 with some shield,
    max payloads kept unboosted, builds, up to 3 example builds)."""
    best_max = 0; all6 = 0; base_max = 0; ex = []
    for st in stacks:
        n = len(st)
        best = max(sum(damage_shield(st, o, f)[0] == n for o in OBJ) for f in range(1, n + 1))
        base = sum(S.damage(st, o)[0] == n for o in OBJ)
        best_max = max(best_max, best); base_max = max(base_max, base)
        if best == 6:
            all6 += 1
            if len(ex) < 3: ex.append(st)
    return best_max, all6, base_max, len(stacks), ex


# ---- analysis ----
def pick_floor(stack, fixed):
    """Baseline build's shield floor: best mean alive over six payloads, then mean HP, then lower floor."""
    best = None
    for f in range(1, len(stack) + 1):
        r = [damage_shield(stack, o, f, fixed_hp=fixed)[:2] for o in OBJ]
        score = (sum(a for a, _ in r) / 6, sum(h for _, h in r) / 6, -f)
        if best is None or score > best[0]: best = (score, f, r)
    return best[1], best[2]


def matchups(stack, f, free, budget, fixed):
    """Win/tie/loss of free builds (no shield) vs the build with shield f, over payloads x free builds."""
    kb = [key(*damage_shield(stack, o, f, fixed_hp=fixed)[:2], budget, stack) for o in OBJ]
    w = t = l = 0
    for F in free:
        for p, o in enumerate(OBJ):
            kf = key(*damage_shield(F, o)[:2], budget, F)
            if kf > kb[p]: w += 1
            elif kf < kb[p]: l += 1
            else: t += 1
    return w, t, l


def report(P, name, B, L):
    print(f'\n=== {name} {B}/{L} (spend {SPEND}, pct {PCT}) ===')
    pop = all_towers(B, L) if name != 'High Rise' else sample_towers(B, L, SAMPLE)
    n = len(pop); chunks = [pop[i:i + 2000] for i in range(0, n, 2000)]
    chk = P.map(check_worker, chunks, 1)
    print(f'port check (shield=None vs da066 port): {sum(r for r, _ in chk):,} payload rows, {sum(b for _, b in chk)} mismatches')
    keys = []
    for part in P.map(keys_worker, [(c, B) for c in chunks], 1): keys += part
    sp = [sorted(k[p] for k in keys) for p in range(6)]
    avg = [sum(n - bisect.bisect_right(sp[p], k[p]) for p in range(6)) / 6 for k in keys]
    order = sorted(range(n), key=lambda i: (avg[i], pop[i]))
    mid = order[int(PCT * (n - 1))]; base_build = pop[mid]
    print(f'population: {n:,} builds ({"all legal" if name != "High Rise" else "random sample"}); baseline build {short(base_build)} ({"-".join(base_build)}), mean rank {avg[mid]:.0f} of {n:,}')
    lbl = {'Standard': 'STD', 'Tight': 'TIGHT', 'High Rise': 'HR'}[name]
    m, _ = X.run(P, f'{lbl} DA-121 {B}/{L} spend{SPEND}', B, .5, L)
    free = [tuple(t[::-1]) for p, t in m if p > .03]
    print(f'free (competitive, >3%) builds: {len(free)}; top share {m[0][0]:.1%}')
    g = P.map(guar_worker, chunks, 1)
    best_max = max(x[0] for x in g); all6 = sum(x[1] for x in g); base_max = max(x[2] for x in g); tot = sum(x[3] for x in g)
    print(f'guarantee: builds where some shield keeps all floors on all 6 payloads: {all6:,} of {tot:,}; max payloads with all floors kept: with shield {best_max}/6, without {base_max}/6')
    for x in g:
        for st in x[4][:1]: print('  e.g. guarantee build:', '-'.join(st), 'shield floors:', [f for f in range(1, len(st) + 1) if sum(damage_shield(st, o, f)[0] == len(st) for o in OBJ) == 6])
    out = {}
    for fixed in (False, True):
        f, ab = pick_floor(base_build, fixed)
        un = [damage_shield(base_build, o)[:2] for o in OBJ]
        w, t, l = matchups(base_build, f, free, B, fixed)
        uw, _, _ = matchups(base_build, None, free, B, fixed)
        tot_m = 6 * len(free)
        tag = 'fixed-hp candidate' if fixed else 'as written'
        print(f'[{tag}] shield floor {f}')
        print(f'  alive unboosted per payload {[a for a, _ in un]} mean {sum(a for a, _ in un) / 6:.2f}')
        print(f'  alive boosted   per payload {[a for a, _ in ab]} mean {sum(a for a, _ in ab) / 6:.2f}')
        print(f'  free builds beat boosted baseline: {w}/{tot_m} = {w / tot_m:.1%} (ties {t / tot_m:.1%}, loss {l / tot_m:.1%})')
        print(f'  reference: free builds beat unboosted baseline: {uw}/{tot_m} = {uw / tot_m:.1%}')
        out[tag] = (f, un, ab, w / tot_m, uw / tot_m, all6)
    return out


def main():
    with Pool(os.cpu_count()) as P:
        rows = bad = 0
        for _, stack in S.STACKS:
            for o in OBJ:
                rows += 1; bad += damage_shield(stack, o)[:2] != S.damage(stack, o)
        print(f'da066 stacks (12 x 6 payloads): {rows} rows, {bad} mismatches vs no-shield port')
        res = {}
        for name, B, L in MODES:
            res[name] = report(P, name, B, L)
        print(f'\nSUMMARY spend {SPEND} pct {PCT} (free-build win share; target >= 40%)')
        for name, d in res.items():
            for tag, (f, un, ab, share, ushare, all6) in d.items():
                if tag != 'as written': continue
                print(f'{name:10} shield {f:2} alive unboosted {sum(a for a, _ in un) / 6:.2f} boosted {sum(a for a, _ in ab) / 6:.2f} free wins {share:.1%} (unboosted baseline {ushare:.1%}) guarantee builds {all6}')


if __name__ == '__main__':
    main()
