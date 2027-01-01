// node art/underwater/light.js — elevation-matched sky, periodic refracted light and shaft profile.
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
const {sin,cos,hypot,exp,PI}=Math,t=2*PI
const stops=[[-1.01,8,10,49],[-.25,16,26,93],[0,24,55,161],[.24,22,94,202],[.53,14,164,229],[.73,37,218,239],[1,173,255,255]]
for(const face of ['sea','surface','abyss'])paint(face,512,(u,v)=>{
 const x=u*2-1,y=1-v*2,h=(face==='sea'?y:face==='surface'?1:-1)/hypot(x,y,1)
 const k=stops.findIndex(s=>s[0]>=h),a=stops[k-1],c=stops[k]
 const f=Math.max(0,1-x*x)**2*Math.max(0,1-y*y)**2
 const stripes=sin(34*x/(1.8-y)+.6*sin(28*x))+cos(51*x/(1.8-y))+.5*cos(112*x/(1.8-y))
 const light=f*(face==='sea'?Math.max(0,h)*stripes*23:face==='surface'?38*cos(x*18+cos(y*21))*sin(y*39+2*cos(x*29)):0)
 return [1,2,3].map(l=>a[l]+(c[l]-a[l])*(h-a[0])/(c[0]-a[0])+light).concat(255)
})
paint('ripple',512,(u,v)=>{
 let x=t*u,y=t*v
 x+=.17*sin(3*y+sin(2*x))+.1*cos(4*x+3*y)
 y+=.21*cos(2*x-y)+.09*sin(5*y+2*x)
 let a=1e5,b=a
 for(let i=-1;i<=7;i++)for(let j=-1;j<=7;j++){
  const d=hypot(x*6/t-i-.35*cos(t*(2*i+j)/6),y*6/t-j-.31*sin(t*(i-2*j)/6+.7))
  if(d<a){b=a;a=d}else b=Math.min(d,b)
 }
 return [190,255,252,(188*exp(-17*(b-a))+60*exp(-4*(b-a)))*(1+.35*sin(5*x-y))]
})
paint('ray',128,(u,v)=>[218,253,255,255*sin(v*PI)**2*(1-u)**.7])
paint('bubble',128,(u,v)=>{
 const r=hypot(u-.5,v-.5)
 return [201,244,255,235*exp(-1100*(r-.425)**2)+250*exp(-165*((u-.34)**2+(v-.26)**2))+30*(r<.4)]
})
