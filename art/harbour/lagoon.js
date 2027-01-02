// node art/harbour/lagoon.js. Cube elevation, warped sun caustics and sand shelves.
const {deflateSync,crc32}=require('node:zlib'), fs=require('node:fs')
const u32=x=>{let b=Buffer.alloc(4);b.writeUInt32BE(x);return b}
function chunk(type,bytes){
 const data=Buffer.concat([Buffer.from(type),bytes])
 return Buffer.concat([u32(bytes.length),data,u32(crc32(data))])
}
function paint(name,n,pixel){
 const raw=Buffer.alloc(n*(1+4*n))
 for(let i=0;i<n;i++)for(let j=0;j<n;j++)
   pixel(j/(n-1),i/(n-1)).forEach((v,k)=>raw[i*(4*n+1)+4*j+k+1]=Math.max(0,Math.min(255,Math.round(v))))
 fs.writeFileSync(__dirname+'/'+name+'.png',Buffer.concat([Buffer.from('89504e470d0a1a0a','hex'),
 chunk('IHDR',Buffer.concat([u32(n),u32(n),Buffer.from([8,6,0,0,0])])),chunk('IDAT',deflateSync(raw)),chunk('IEND',Buffer.alloc(0))]))
}

const {sin,cos,exp,hypot,PI,max,min,abs}=Math
const clamp=x=>min(1,max(0,x)),mix=(a,b,t)=>a.map((c,i)=>c+(b[i]-c)*clamp(t))
for(const face of ['sky','zenith','nadir']) paint(face,512,(u,v)=>{
 let x=u*2-1,y=1-v*2,h=(face=='sky'?y:face=='zenith'?1:-1)/hypot(x,y,1)
 let sky=mix([196,246,255],[47,166,255],h*2.7)
 sky=mix(sky,[19,86,216],(h-.37)*1.65)
 let wisps=sin(12*x+3*sin(24*h))+sin(28*x+5*h)+.4*cos(50*x+20*h)
 return mix(sky,[255,254,247],exp(-((h-.24)**2)*80)*max(0,wisps)*.27*(1-x*x)**2).concat(255)
})
paint('tide',512,(u,v)=>{
 let x=2*PI*u,y=2*PI*v
 let a=x+.17*sin(y*3+cos(2*x)),b=y+.2*sin(2*x+sin(y*4))+.08*cos(5*x-3*y)
 let p=sin(a*5+b)+.66*cos(6*b-a)+.35*sin(12*a+6*b)+.13*sin(15*b-19*a)
 let r=abs(p),glint=max(0,cos(17*x+3*sin(5*y))*cos(23*y+sin(8*x)))
 return [210,255,255,17+110*exp(-r*r*78)+100*glint**12]
})
paint('shoal',1024,(u,v)=>{
 let x=u-.5,y=v-.5,r=hypot(x*.8,y)
 let a=sin(44*x+3*sin(37*y))+cos(56*y+2*sin(21*x))+.32*cos(83*x-106*y)
 let sand=exp(-((r-.116)**2)*360)*(.57+.16*a+.03*sin(r*850))
 let reef=mix([10,98,167],[8,181,191],( .49-r)*3+a*.05)
 return mix(reef,[175,255,216],sand).concat(255)
})
