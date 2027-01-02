"""DA-164. Matched Shield Floor fairness check, run from tests/balance: python -I da164_fair.py
Per mode, sample six-seat rounds with fresh.py's policies (build, ratings, winners). Seat 0 plays the same
tower with and without a shield; rivals stay unshielded. Variants and placements are defined below."""
import math, os, sys, time
sys.dont_write_bytecode = True
from collections import Counter
from functools import lru_cache
from itertools import combinations
from random import Random
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
from da121_shield import damage_shield, MODES, OBJ, S, MAT, SHIELD_HP
from fresh import build, ratings, winners, MATS

N = int(next((a.split('=')[1] for a in sys.argv if a.startswith('--n=')), 3000))
SEED, CAP, SPEND = 164, 20, 1.0
VARIANTS = ['current', 'A', 'B']
PLACEMENTS = ['bottom', 'middle', 'top', 'best']
R_OF = {'Standard': 0, 'Tight': 1, 'High Rise': 3}  # fresh.py round index that gives each mode its policy rules


def sim(stack, obj, shield, variant='current'):
    """Port of Damage.luau with fixed HP (fresh.py's result). Returns (alive, hp).
    current: as written. A: held floor takes 75% of its incoming pressure+support, no save, all drop.
    B: one save as written, then the held floor is re-checked once at Wood strength on post-save energy."""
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
        mine = i == shield
        scale = .75 if (variant == 'A' and mine) else 1
        stress = scale * (pressure + support) / st
        if stress >= 1 and mine and not held and variant != 'A':
            held = True
            if alive >= i: alive = i
            health = SHIELD_HP
            energy = max(0, energy - SPEND * (st * .48 + soak * .75) / math.sqrt(mass) + load * .08)
            load = 0
            if variant == 'B':
                sw = MAT['Wood'][0]
                if energy * (1 + focus * (1 / area - 1)) / sw >= 1:
                    alive = i - 1; health = 0
                    energy = max(0, energy - (sw * .48 + soak * .75) / math.sqrt(mass))
        elif stress >= 1:
            alive = i - 1; health = 0
            energy = max(0, energy - (st * .48 + soak * .75) / math.sqrt(mass) + load * .08)
            load = 0
        else:
            health += S.rnd(100 * (1 - stress * .72))
            energy = max(0, energy * .76 - soak); load += w
    return alive, health


def self_check():
    rng = Random(1640); cases = bad = 0
    for _ in range(400):
        t = tuple(rng.choices(MATS, k=rng.randint(1, 12)))
        for o in OBJ:
            for f in [None] + list(range(1, len(t) + 1)):
                cases += 1
                bad += sim(t, o, f, 'current') != damage_shield(t, o, f, fixed_hp=True)[:2]
    return cases, bad


@lru_cache(None)
def best_floor(t, variant):
    best = None
    for f in range(1, len(t) + 1):
        r = [sim(t, o, f, variant) for o in OBJ]
        score = (sum(a for a, _ in r) / 6, sum(h for _, h in r) / 6, -f)
        if best is None or score > best[0]: best = (score, f)
    return best[1]


def floor_of(t, placement, variant):
    n = len(t)
    if placement == 'bottom': return 1
    if placement == 'middle': return (n + 1) // 2
    if placement == 'top': return n
    return best_floor(t, variant)  # chosen from the six payloads only, never the roll


def run_mode(name, base, limit, n):
    rng = Random(SEED + sum(map(ord, name)))
    lineups = [list(c) for c in combinations(range(4), 2)]
    base_wins = 0; won = Counter(); flips = Counter()
    for k in range(n):
        players = list(range(4)) + lineups[k % 6]
        rng.shuffle(players)  # seat 0 gets a random policy mix
        towers = [build(rng, p, R_OF[name], base, limit, CAP) for p in players]
        j = rng.randrange(6)
        rivals = [(*ratings(t)[j], S.cost(t)) for t in towers[1:]]
        t0 = towers[0]; c0 = S.cost(t0)
        won0 = 0 in winners([(*ratings(t0)[j], c0)] + rivals, False)
        base_wins += won0
        for v in VARIANTS:
            for pl in PLACEMENTS:
                a, h = sim(t0, OBJ[j], floor_of(t0, pl, v), v)
                won1 = 0 in winners([(a, h, c0)] + rivals, False)
                won[v, pl] += won1
                flips[v, pl] += (won1 and not won0)
    return base_wins, won, flips


def main():
    t_start = time.perf_counter()
    cases, bad = self_check()
    print(f'self-check: current variant vs damage_shield {cases:,} cases, {bad} mismatches')
    assert bad == 0
    print(f'N={N} rounds per mode, seed={SEED}, cap={CAP}, payload uniform over 6 objects, '
          f'ties: each co-winner counts as a win (fresh.py rule)')
    print(f"{'mode':10}|{'variant':8}|{'placement':10}|{'no shield':>10}|{'shield':>8}|{'delta pp':>9}|{'flips L->W':>11}")
    for name, base, limit in MODES:
        bw, won, flips = run_mode(name, base, limit, N)
        for v in VARIANTS:
            for pl in PLACEMENTS:
                p0 = bw / N * 100; p1 = won[v, pl] / N * 100
                print(f'{name:10}|{v:8}|{pl:10}|{p0:9.1f}%|{p1:7.1f}%|{p1 - p0:+9.1f}|{flips[v, pl] / N * 100:10.1f}%')
    print(f'elapsed {time.perf_counter() - t_start:.1f}s')


if __name__ == '__main__':
    main()
