"""DA-129 original procedural textures. Run with Python 3, no dependencies."""
from math import sin, cos, exp, sqrt, atan2, floor
from pathlib import Path
from random import Random
import struct, zlib

rng = Random(129)
grid = [rng.random()-.5 for _ in range(65536)]
def noise(x,y):
    i,j=floor(x),floor(y)
    a,b=x-i,y-j
    a,b=a*a*(3-2*a),b*b*(3-2*b)
    k=(i+j*256)%65536
    return (grid[k]*(1-a)+grid[(k+1)%65536]*a)*(1-b)+(grid[(k+256)%65536]*(1-a)+grid[(k+257)%65536]*a)*b

def earth(i,j):
    x,y=(i-255.5)/201,(255.5-j)/201
    r=sqrt(x*x+y*y)
    if r>1:
        return 22,128,255,235*exp(-19*(r-1))*min(1,(1.265-r)*20)
    z=sqrt(1-r*r)
    u,v=3.6*atan2(x,z)+13,y*4
    n=noise(u,v)+.48*noise(u*3,v*3)+.2*noise(u*9,v*9)+.08*noise(u*26,v*26)
    clouds=noise(u*1.6,3*v+1.2*sin(u*1.45)+n)+.4*noise(6*u,v*11)+.16*noise(u*18,v*26)
    base=(36,192,132) if n>.2 else (136,228,118) if n>.04 else (34,225,229) if n>-.025 else (17,93+41*z,246)
    if clouds>.235 or abs(y)>.93+n*.15: base=(245,255,255)
    elif clouds>.17: base=[v*.46+136 for v in base]
    light=max(.06,min(1,.17+.69*z+.56*y-.68*x))
    edge=(1-z)**2.3
    if light<.34 and .04<n<.21 and rng.random()<.085: return 255,187,76,255
    return [a*light+b*edge+c for a,b,c in zip(base,(132,236,251),(1,6,35))]+[255]

stars={}
for k in range(2250):
    x,y=rng.randrange(512),rng.randrange(512)
    size=rng.choice([.3,.39,.5,.56,.71]) if k%10 else .94
    if k>=1540: continue  # Preserve the original city-light random sequence.
    for a in range(-4,5):
        for b in range(-4,5):
            stars[(x+a,y+b)]=255*exp(-(a*a+b*b)/size**2)
def sky(i,j):
    u,v=i/512,j/512
    f=sin(3.14159*u)*sin(3.14159*v)
    band=f*exp(-((v-.37-.12*sin(6.28*u))/.112)**2)*(1+noise(u*14,v*14)+.5*noise(u*48,v*48))
    s=stars.get((i,j),0)
    return 1+26*band+s*.85,1+33*band+s*.92,3+92*band+s*1.3,255

def chunk(tag,data):
    return struct.pack('>I',len(data))+tag+data+struct.pack('>I',zlib.crc32(tag+data))
for fn,n in [(earth,512),(sky,512)]:
    data=bytearray()
    for j in range(n):
        data.append(0)
        for i in range(n): data.extend(max(0,min(255,int(c))) for c in fn(i,j))
    Path(__file__).with_name(fn.__name__+'.png').write_bytes(b'\x89PNG\r\n\x1a\n'+chunk(b'IHDR',struct.pack('>2I5B',n,n,8,6,0,0,0))+chunk(b'IDAT',zlib.compress(data))+chunk(b'IEND',b''))
