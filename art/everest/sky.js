// Original Everest sky. Run node art/everest/sky.js. Each pixel samples
// elevation on a unit sphere, so the same horizon wraps all four sides.
const {deflateSync,crc32}=require('node:zlib'), fs=require('node:fs')
const n=512, u32=x=>{let b=Buffer.alloc(4);b.writeUInt32BE(x);return b}
function chunk(type,bytes){
 const data=Buffer.concat([Buffer.from(type),bytes])
 return Buffer.concat([u32(bytes.length),data,u32(crc32(data))])
}
const stops=[[-1,120,151,210],[-.2,201,222,253],[0,243,221,195],[.115,123,203,249],[.38,30,127,222],[.72,13,65,158],[1,14,39,110]]
for(const face of ['sky','top','bottom']){
 const b=Buffer.alloc(n*(1+3*n))
 for(let i=0;i<n;i++) for(let j=0;j<n;j++){
  const x=j*2/(n-1)-1,y=1-i*2/(n-1),h=(face=='sky'?y:face=='top'?1:-1)/Math.hypot(x,y,1)
  const k=stops.findIndex(s=>s[0]>=h),a=stops[k-1],c=stops[k]
  for(let l=1;l<=3;l++) b[i*(3*n+1)+j*3+l]=Math.round(a[l]+(c[l]-a[l])*(h-a[0])/(c[0]-a[0]))
 }
 fs.writeFileSync(__dirname+'/'+face+'.png',Buffer.concat([Buffer.from('89504e470d0a1a0a','hex'),
 chunk('IHDR',Buffer.concat([u32(n),u32(n),Buffer.from([8,2,0,0,0])])),chunk('IDAT',deflateSync(b)),chunk('IEND',Buffer.alloc(0))]))
}
