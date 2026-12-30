"""Can ANY legal tower beat the predicted mix of builds? Adds exploiters back until none gains much (double oracle)."""
import sys; sys.path.insert(0, __file__.rsplit('verify.py', 1)[0] or '.')
from tune import *
def everything(B, fade, L):
    cnt, allr, _ = search(B, 45, fade, L, 10**9)
    return {x[2]: x[3] for x in allr}
def solve(a):
    name, B, fade, L = a; T = everything(B, fade, L); keys = list(T)
    pool = {t: T[t] for t in sorted(keys, key=lambda t: (sum(s[0] for s in T[t]), sum(s[1] for s in T[t])))[-300:]}
    for step in range(12):
        m = [(p, t) for p, t in meta(list(pool.items()), 5000) if p > .004]
        edge = lambda t: sum(p * sum((x > y) - (x < y) for x, y in zip(T[t], T[q])) for p, q in m) / 6
        ranked = heapq.nlargest(40, ((edge(t), t) for t in keys)); gain = ranked[0][0]
        if gain < .02 or all(t in pool for _, t in ranked[:10]): break
        for _, t in ranked: pool[t] = T[t]
    beat = max(sum((x > y) - (x < y) for x, y in zip(T[t], T[m[0][1]])) for t in keys)
    mats = {k: sum(p for p, t in m if k in t) for k in BASE}
    return (f"{name}: {len(T):,} towers, {step+1} passes, best exploiter edge {gain:+.1%}\n  live builds (>3%): {sum(p > .03 for p, _ in m)}, top build {m[0][0]:.0%}, best counter to top build wins net {beat} of 6 payloads\n  "
            + ' '.join(f'{k}:{v:.0%}' for k, v in mats.items()) + '\n' + '\n'.join(f"    {p:4.0%} {'-'.join(x[:3] for x in t[::-1])}  floors {[s[0] for s in T[t]]}" for p, t in m[:6]))
if __name__ == '__main__':
    J = [('Standard now', 150, 1, 8), ('Standard Rubber fade .5', 150, .5, 8), ('Tight now 100/8', 100, 1, 8), ('Tight 120/6 fade .5', 120, .5, 6)]
    with Pool(4) as p:
        for r in p.imap(solve, J): print(r, flush=True)
