"""DA balance: diminishing Rubber soak. Exhaustive tower search + mixed-strategy meta, per variant.
Port of Damage.luau and Scoring.luau (floors, then HP, then lower cost). usage: tune.py"""
import math, heapq, random
from multiprocessing import Pool
BASE = dict(Wood=(10,18,5,2), Bamboo=(20,24,3,1), Brick=(20,34,8,5), Rubber=(25,23,45,2), Concrete=(35,54,11,8), Steel=(44,82,14,10))
O = dict(BALL=(1,61,.48), SOFA=(2,53,1.8), ANVIL=(3,95,.72), SAFE=(4,70,.4), MATTRESS=(2,38,1.9), KETTLEBELL=(4,66,.26))
N = list(O); PP = [(math.sqrt(m), e, 1 + .24 * (1 / a - 1), 1 + .65 * (1 / a - 1)) for m, e, a in O.values()]
rnd = lambda v: math.floor(v + .5)
def search(B, soak, fade, L=8, keep=250):
    M = dict(BASE); M['Rubber'] = (25, 23, soak, 2); mats = list(M)
    allr = []; spec = [[] for _ in N]; cnt = 0
    def push(h, k, n):
        if len(h) < n: heapq.heappush(h, k)
        elif k > h[0]: heapq.heapreplace(h, k)
    def go(t, credit, st, rub):
        nonlocal cnt
        d = len(t)
        if d:
            cnt += 1; sc = tuple((d - s[2], s[3], credit) for s in st)
            push(allr, (sum(s[0] for s in sc), sum(s[1] for s in sc), t, sc), keep)
            for i in range(6): push(spec[i], (sc[i], t, sc), 25)
        if d == L: return
        for k in mats:
            c, s, sk, w = M[k]
            if c > credit: continue
            if k == 'Rubber': sk *= fade ** rub      # each further Rubber, counted from the top, soaks less
            new = []
            for (rm, _, f, fb), (e, load, lost, hp) in zip(PP, st):
                stress = (e * (fb if k == 'Brick' else f) + load * (.94 if k == 'Rubber' else .31)) / s
                if stress >= 1: new.append((max(0, e - (s * .48 + sk * .75) / rm + load * .08), 0, d + 1, 0))
                else: new.append((max(0, e * .76 - sk), load + w, lost, hp + rnd(100 * (1 - stress * .72))))
            go(t + (k,), credit - c, new, rub + (k == 'Rubber'))
    go((), B, [(p[1], 0, 0, 0) for p in PP], 0)
    return cnt, allr, spec
def meta(cands, it=6000):
    """Fictitious play on 'who wins the round' with a uniformly random payload."""
    n = len(cands); S = [c[1] for c in cands]
    pay = lambda a, b: sum((x > y) - (x < y) for x, y in zip(S[a], S[b]))
    cum = [0] * n; use = [0] * n; cur = 0; cache = {}
    for _ in range(it):
        use[cur] += 1
        if cur not in cache: cache[cur] = [pay(a, cur) for a in range(n)]
        row = cache[cur]; cum = [x + y for x, y in zip(cum, row)]; cur = max(range(n), key=cum.__getitem__)
    return sorted(((u / it, cands[i][0]) for i, u in enumerate(use) if u), reverse=True)
def run(a):
    name, B, soak, fade = a; cnt, allr, spec = search(B, soak, fade)
    c = {}
    for x in allr: c[x[2]] = x[3]
    for h in spec:
        for x in h: c[x[1]] = x[2]
    m = meta(list(c.items())); best = [max(h)[0][0] for h in spec]; top = max(allr)
    mats = {k: sum(p for p, t in m if k in t) for k in BASE}
    tie = sum(p * p for p, _ in m); dbl = sum(p for p, t in m if t.count('Rubber') >= 2)
    return (name, B, soak, fade, cnt, best, [s[0] for s in top[3]], top[2][::-1], m[0][0], sum(p > .03 for p, _ in m), tie, dbl, mats, [(round(p, 2), t[::-1]) for p, t in m[:3]])
if __name__ == '__main__':
    V = [('current', 45, 1), ('fade .5', 45, .5), ('fade .35', 45, .35), ('fade .25', 45, .25), ('fade .1', 45, .1), ('soak 30', 30, 1), ('soak 35 fade .5', 35, .5), ('soak 35 fade .25', 35, .25), ('soak 28 fade .5', 28, .5)]
    jobs = [(n, B, s, f) for B in (150, 100) for n, s, f in V]
    with Pool(6) as p: res = p.map(run, jobs, 1)
    for r in res:
        name, B, soak, fade, cnt, best, gen, tow, share, k, tie, dbl, mats, m = r
        print(f'{B} {name:17} best {sum(best)} {best} all-rounder {sum(gen)} {gen} | top build {share:4.0%} of meta, {k:2} live builds, mirror {tie:4.0%}, 2+Rubber {dbl:4.0%}')
        print('      ', ' '.join(f'{a}:{b:.0%}' for a, b in mats.items()), '|', '-'.join(x[:3] for x in tow))
