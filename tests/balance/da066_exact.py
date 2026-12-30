"""DA-066 exact check: streams every legal tower (no beam), double-oracle meta, exploiter edge. Port of Damage/Scoring as in tune.py.
usage: python -I hr_exact.py label B fade L [label B fade L ...]"""
import sys, time, heapq, os
from multiprocessing import Pool
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from tune import BASE, PP, rnd, meta


def mkM():
    M = dict(BASE); M['Rubber'] = (25, 23, 45, 2); return M


def step(st, k, d, s, sk, w):
    new = []
    for (rm, _, f, fb), (e, load, lost, hp) in zip(PP, st):
        stress = (e * (fb if k == 'Brick' else f) + load * (.94 if k == 'Rubber' else .31)) / s
        if stress >= 1:
            new.append((max(0, e - (s * .48 + sk * .75) / rm + load * .08), 0, d, 0))
        else:
            new.append((max(0, e * .76 - sk), load + w, lost, hp + rnd(100 * (1 - stress * .72))))
    return new


def walk(M, fade, L, t, credit, st, rub, d, visit):
    if d:
        visit(t, credit, st, d)
    if d == L:
        return
    for k in M:
        c, s, sk, w = M[k]
        if c > credit:
            continue
        skx = sk * fade ** rub if k == 'Rubber' else sk
        walk(M, fade, L, t + (k,), credit - c, step(st, k, d + 1, s, skx, w), rub + (k == 'Rubber'), d + 1, visit)


def start(M, fade, B, prefix):
    st = [(p[1], 0, 0, 0) for p in PP]; t = (); credit = B; rub = 0; d = 0
    for k in prefix:
        c, s, sk, w = M[k]; skx = sk * fade ** rub if k == 'Rubber' else sk
        st = step(st, k, d + 1, s, skx, w); t += (k,); credit -= c; rub += (k == 'Rubber'); d += 1
    return st, t, credit, rub, d


def scof(st, d, credit):
    return tuple((d - x[2], x[3], credit) for x in st)


def collect(B, fade, L, prefix):
    M = mkM(); st, t, credit, rub, d = start(M, fade, B, prefix)
    allr = []; spec = [[] for _ in range(6)]; n = [0]
    def visit(t, credit, st, d):
        n[0] += 1
        sc = scof(st, d, credit)
        item = (sum(x[0] for x in sc), sum(x[1] for x in sc), t, sc)
        if len(allr) < 250: heapq.heappush(allr, item)
        elif item > allr[0]: heapq.heapreplace(allr, item)
        for i in range(6):
            it = (sc[i], t, sc)
            if len(spec[i]) < 25: heapq.heappush(spec[i], it)
            elif it > spec[i][0]: heapq.heapreplace(spec[i], it)
    walk(M, fade, L, t, credit, st, rub, d, visit)
    return n[0], allr, spec


def scan(B, fade, L, prefix, mix, top_sc):
    M = mkM(); st, t, credit, rub, d = start(M, fade, B, prefix)
    heap = []; bnet = [-9, None, None]; n = [0]
    def visit(t, credit, st, d):
        n[0] += 1
        sc = scof(st, d, credit)
        e = sum(p * sum((x > y) - (x < y) for x, y in zip(sc, q)) for p, q in mix) / 6
        item = (e, t, sc)
        if len(heap) < 40: heapq.heappush(heap, item)
        elif item > heap[0]: heapq.heapreplace(heap, item)
        nt = sum((x > y) - (x < y) for x, y in zip(sc, top_sc))
        if nt > bnet[0]: bnet[:] = [nt, t, sc]
    walk(M, fade, L, t, credit, st, rub, d, visit)
    return n[0], heap, bnet


def w1(a): return collect(*a)
def w2(a): return scan(*a)


def prefixes(B):
    M = mkM()
    return [(a, b) for a in M for b in M if M[a][0] + M[b][0] <= B]


def run(P, label, B, fade, L):
    t0 = time.time()
    pre = prefixes(B)
    res = P.map(w1, [(B, fade, L, p) for p in pre] + [(B, fade, 1, ())], 1)
    total = sum(r[0] for r in res)
    allr = []; spec = [[] for _ in range(6)]
    for n, a, s in res:
        allr += a
        for i in range(6): spec[i] += s[i]
    C = {x[2]: x[3] for x in heapq.nlargest(250, allr)}
    for i in range(6):
        for x in heapq.nlargest(25, spec[i]): C[x[1]] = x[2]
    rounds = 0
    while True:
        rounds += 1
        m = meta(list(C.items()))
        top_sc = C[m[0][1]]
        mix = [(p, C[t]) for p, t in m if p > .004]
        res2 = P.map(w2, [(B, fade, L, p, mix, top_sc) for p in pre] + [(B, fade, 1, (), mix, top_sc)], 1)
        cand = heapq.nlargest(40, [x for r in res2 for x in r[1]], key=lambda x: x[0])
        net = max((r[2] for r in res2), key=lambda x: x[0])
        if cand[0][0] < .02 or all(x[1] in C for x in cand[:10]) or rounds >= 8: break
        for x in cand: C[x[1]] = x[2]
    mats = {k: sum(p for p, t in m if k in t) for k in BASE}
    print(f'== {label}: {total:,} towers, {rounds} oracle rounds, {round(time.time()-t0)}s')
    print(f'   candidates {len(C)}; live builds (>3%) {sum(p > .03 for p, _ in m)}; top build {m[0][0]:.1%} ({"-".join(x[:3] for x in m[0][1][::-1])}); best exploiter edge {cand[0][0]:+.2%} ({"-".join(x[:3] for x in cand[0][1][::-1])}); best counter to top nets {net[0]} of 6')
    print('   ' + ' '.join(f'{k}:{v:.0%}' for k, v in mats.items()))
    for p, t in m[:6]:
        print(f'    {p:6.1%} {"-".join(x[:3] for x in t[::-1])}  floors {[s[0] for s in C[t]]}')
    sys.stdout.flush()
    return m, C


if __name__ == '__main__':
    args = sys.argv[1:]
    with Pool(os.cpu_count()) as P:
        for i in range(0, len(args), 4):
            label, B, fade, L = args[i], int(args[i+1]), float(args[i+2]), int(args[i+3])
            run(P, label, B, fade, L)

