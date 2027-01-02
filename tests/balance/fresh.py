"""DA-158. Run python -B tests/balance/fresh.py or pass --check to emit the Studio parity test."""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import combinations, product
from random import Random
import csv, json, sys
from pathlib import Path
from da121_shield import damage_shield, MODES, OBJ, S

POLICY = ['Spend', 'Save', 'Wood', 'Random']
ORDER = [0, 1, 0, 2]
MATS = list(S.COST)
N = 2400


def result(t, obj, shield=None):
    return damage_shield(t, OBJ[obj], shield, fixed_hp=True)[:2]


def winners(scores, share):
    keys = [(alive, hp, 0 if share else -cost) for alive, hp, cost in scores]
    best = max(keys)
    return [i for i, k in enumerate(keys) if k == best and k[0]]


def check():
    print("""local f=game.ReplicatedStorage.FirstDrop
local d=require(game.ServerScriptService.Damage)
local score=require(game.ServerScriptService.Scoring)
local objects=require(f.Objects)
local function row(name,m)
 return {name=name,stack={m},hit={alive=1,hp=70}}
end
assert(score({row("A","Steel"),row("B","Wood")})=="B")
assert(score({row("A","Brick"),row("B","Bamboo")})=="A + B")
local cases=0
local function test(j,rows,expected)
 for i,r in rows do
  r.name=tostring(i)
  r.stack=r[1]
  r.hit=d(r.stack,objects[j],r[2])
  assert(r.hit.alive==r[3] and r.hit.hp==r[4],i)
  cases+=1
 end
 assert(score(rows)==expected,expected)
end""")
    rng = Random(158)
    for j in range(6):
        for i in range(24):
            ts = [tuple(rng.choices(MATS, k=rng.randint(1, 12))) for _ in range(6)]
            if i == 0:
                ts = [('Wood',)] * 6
            if i == 1:
                ts = [('Steel',)*3]*6
            if i == 2:
                ts = [('Steel','Wood',m) for m in MATS]
            rows = []
            scores = []
            for k,t in enumerate(ts):
                shield = rng.randint(1,len(t)) if i>2 and k%2 else None
                a,h = result(t,j,shield)
                rows.append([t, shield or 0, a, h])
                scores.append((a,h,S.cost(t)))
            names = ' + '.join(str(k+1) for k in winners(scores,False))
            print('test(%d,%s,"%s")' % (j+1,json.dumps(rows).replace('[','{').replace(']','}'),names))
    print('return cases')


def random_tower(rng, budget, limit):
    t = []
    while budget >= 10 and len(t)<limit:
        m = rng.choice([m for m in MATS if S.COST[m]<=budget])
        t.append(m)
        budget -= S.COST[m]
    return tuple(t)


@lru_cache(None)
def ratings(t):
    return [result(t,j) for j in range(6)]


def rank(t):
    return sum(a*2000+h for a,h in ratings(t))


@lru_cache(None)
def pool(limit):
    # Sample full towers and shorter alternatives. Include earlier reference builds.
    rng = Random(limit)
    top = {tuple(t) for _,t in S.STACKS if len(t)<=limit}
    top.update(('Steel',)*i for i in range(1,7))
    for _ in range(24000):
        n = rng.randint(2,limit)
        top.add(tuple(rng.choices(MATS, k=n)))
        top.add(tuple(['Wood']*(limit-n)+rng.choices(MATS,k=n)))
    groups = defaultdict(list)
    for t in sorted(top):
        if S.cost(t)<=275:
            groups[S.cost(t)].append(t)
    for k in groups:
        groups[k] = sorted(groups[k], key=rank,reverse=True)[:16]
    return groups


@lru_cache(None)
def choices(limit, budget):
    # Spend until no further floor is affordable or the height limit is reached.
    candidates = [t for c,ts in pool(limit).items() if budget-10<c<=budget for t in ts]
    return sorted(candidates,key=rank,reverse=True)[:12]


@lru_cache(None)
def protect(t):
    # One mark chosen before the reveal, even if it never triggers.
    options = [[result(t,j,i) for j in range(6)] for i in range(1,len(t)+1)]
    return max(options,key=lambda xs:sum(a*2000+h for a,h in xs))


def build(rng, p, r, cash, limit, cap):
    if p==3:
        return random_tower(rng,cash,limit)
    if p==2 and r in (0,2):
        return ('Wood',)
    target = cash-min(cap,20) if p==1 and r in (0,2) else cash
    return rng.choice(choices(limit,target))


def run(size,cap,gate,share,bank=False):
    # Same object stream and balanced lineups in every scenario.
    objects = Random(157)
    lineups = list(combinations(range(4),2))
    stats = defaultdict(Counter)
    builds = defaultdict(Counter)
    for match in range(N):
        pair = list(lineups[match%6])
        players = pair if size==2 else list(range(4))+pair
        saved = [0]*size
        lost = [False]*size
        for r,mode in enumerate(ORDER):
            name,base,limit = MODES[mode]
            j = objects.randrange(6)
            scores, towers = [], []
            for i,p in enumerate(players):
                rng = Random((match*4+r)*6+i)
                cash = base+saved[i]
                if bank and p==2 and r in (0,2):
                    # Stress test a saver who spends exactly enough to bank the cap.
                    target = max(c for c in pool(limit) if base/2<=c<=cash-cap)
                    t = rng.choice(pool(limit)[target][:12])
                else:
                    t = build(rng,p,r,cash,limit,cap)
                c = S.cost(t)
                assert c<=cash and len(t)<=limit
                saved[i] = saved[i] if gate and 2*c<base else min(cap,cash-c)
                towers.append(t)
                scores.append((*ratings(t)[j],c))
            w = winners(scores,share)
            key = name,OBJ[j][0]
            s = stats[key]
            s['rounds']+=1
            s['ties']+=len(w)>1
            s['noWinner']+=not w
            s['costDecided']+=winners(scores,True)!=winners(scores,False)
            for i,p in enumerate(players):
                won = i in w
                s[POLICY[p]+'Seats']+=1
                s[POLICY[p]+'Wins']+=won
                if lost[i]:
                    s['afterWipe']+=1
                    s['recovered']+=won
                    if p!=2:
                        s['otherWipes']+=1
                        s['otherRecovered']+=won
                lost[i] = scores[i][0]==0
                if won:
                    builds[key][towers[i]]+=1
                if len(towers[i])==12:
                    s['full12']+=1
                    s['full12Wins']+=won
            # Replay one seat with a shield, holding every other decision fixed.
            i = (match//6+r)%size
            scores[i] = (*protect(towers[i])[j],scores[i][2])
            s['free']+=i in w
            s['shield']+=i in winners(scores,share)
            if players[i]<2:
                s['skilled']+=1
                s['skilledFree']+=i in w
                s['skilledShield']+=i in winners(scores,share)
    assert sum(s['rounds'] for s in stats.values())==4*N
    return stats, builds


def high_rise():
    # Every pair in the sample plays all six drops. A positive counter beats the leader on net.
    sample = [t for ts in pool(12).values() for t in ts]
    for cap in (0,10,15,20,25,50,75):
        cash = 200+cap
        ts = [t for t in sample if S.cost(t)<=cash]
        keys = {t:[(*v,-S.cost(t)) for v in ratings(t)] for t in ts}
        top = sorted(ts,key=rank,reverse=True)[:120]
        def edge(t,u):
            return sum((x>y)-(x<y) for x,y in zip(keys[t],keys[u]))
        leader = max(top,key=lambda t:sum(edge(t,u) for u in top))
        print(cash,len(ts),sum(len(t)==12 for t in ts),leader,S.cost(leader),
              max(edge(t,leader) for t in ts),[v[0] for v in ratings(leader)])


if __name__=='__main__':
    assert winners([(1,70,44),(1,70,10)],False)==[1]
    assert winners([(1,70,44),(1,70,10)],True)==[0,1]
    assert winners([(0,0,10),(0,0,10)],True)==[]
    if '--check' in sys.argv:
        check()
        sys.exit()
    high_rise()
    fields = ['rounds','ties','noWinner','costDecided','afterWipe','recovered','otherWipes','otherRecovered','skilled','skilledFree','skilledShield',
              'full12','full12Wins','free','shield']+[p+k for p in POLICY for k in ('Seats','Wins')]
    with Path(__file__).with_name('fresh.csv').open('w',newline='') as f:
        out = csv.writer(f,lineterminator='\n')
        out.writerow(['size','cap','half','share','mode','object',*fields,'builds','topCount','topBottomFirst',*MATS])
        for cfg in product([2,6],[0,10,15,20,25,50,75],[0,1],[0,1]):
            stats, builds = run(*cfg)
            total = sum(stats.values(),Counter())
            assert total['WoodWins']<max(total['SpendWins'],total['SaveWins'])
            for key,s in sorted(stats.items()):
                b = builds[key]
                top,n = b.most_common(1)[0] if b else ((),0)
                out.writerow([*cfg,*key,*[s[x] for x in fields],len(b),n,' '.join(top),
                              *[sum(n for t,n in b.items() if m in t) for m in MATS]])
    for size,cap in product((2,6),(10,15,20,25,50,75)):
        stats,_ = run(size,cap,1,0,True)
        total = sum(stats.values(),Counter())
        print('Max bank',size,cap,[round(total[p+'Wins']/total[p+'Seats']*100,2) for p in POLICY])
