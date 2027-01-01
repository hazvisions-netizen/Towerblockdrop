-- The Amber Fin and the little survey boat above her. +Z is the exposed broadside.
return function(root,group,part,box,oval,rod,fan,wet)
 local V,C,A=Vector3.new,CFrame.new,CFrame.Angles
 local sin,cos,pi=math.sin,math.cos,math.pi
 local wood,dark,oak,brass,cream="B7603C","492D43","783936","FFA32A","FFE8B3"
 local iron,aqua,glow="22355B","21BCC8","FFF79A"
 local ship=group(root.City,"Galleon",C(159,4,-41)*A(.09,-.88,.12))
 local function bar(m,a,b,h,d,c)
  return part(m,CFrame.lookAt((a+b)*.5,b)*A(0,pi/2,0),V((a-b).Magnitude+.35,h,d),c)
 end
 local function hoop(m,x,y,z,r,w,col)
  for j=1,12 do
   local a=j*pi/6
   part(m,C(x+r*cos(a),y+r*sin(a),z)*A(0,0,a),V(w,.54*r,w),col)
  end
 end
 local stations={{-40,1,10},{-33,8,5},{-25,12,2},{-16,15,0},{-8,16,0},{0,16,0},{9,16,0},{18,15,1},{27,13,3},{35,12,4}}
 local function plank(i,j,s)
  local x,z,rise=unpack(stations[i])
  return V(x,-10+3.4*j+rise,s*z*(.6+.4*math.min(j/4,1)))
 end
 for i=1,#stations-1 do
  local a,b=plank(i,6,1),plank(i+1,6,1)
  wet(part(ship,C((a.X+b.X)*.5,(a.Y+b.Y)*.5,0)*A(0,0,math.atan2(b.Y-a.Y,b.X-a.X)),
   V((b-a).Magnitude,1.5,a.Z+b.Z),if i%2==0 then wood else "DD8551"),13,.23)
  for _,s in {-1,1} do
   for j=0,7 do
    if s==1 and (i>=4 and i<=6 and j>=2 and j<=5 or i==7 and j==4) then continue end
    local c=if j==7 then brass elseif j==6 or j==0 then dark elseif j%2==0 then wood else oak
    bar(ship,plank(i,j,s),plank(i+1,j,s),if j==7 then 1.6 else 3.27,if j>=6 then 2.2 else 1.4,c)
   end
   if s<0 or i<5 or i>6 then
    local mid=plank(i,4,s)+V(0,0,1.1*s)
    bar(ship,plank(i,0,s),mid,2,2,dark)
    bar(ship,mid,plank(i,if i==3 or i==7 then 9 else 7,s)+V(0,0,s),2.1,2.2,dark)
    oval(ship,mid.X,mid.Y,mid.Z+s,1.3,1.3,1.3,brass)
   end
  end
 end
 box(ship,35,2,0,2,23,24,oak)
 bar(ship,V(-36,-1,0),V(-43,26,0),4,4,oak)
 rod(ship,V(-34,18,0),V(-56,29,0),2.7,brass)
 rod(ship,V(-55,28,0),V(-39,8,0),.62,dark)
 -- Jagged broken timbers frame a coin spill inside the hold.
 box(ship,-3,-1,4,31,17,2,dark)
 box(ship,-3,-6,11,29,2,10,oak)
 for _,s in {-1,1} do
  for i=0,2 do
   part(ship,C(-3+s*12,-3+i*4,15)*A(0,.11*i,s*(.43-i*.25)),V(4+i,1.5,1.7),wood)
  end
 end
 local chest=group(ship,"Strongbox",C(-4,-3,12)*A(0,.22,0))
 box(chest,0,0,0,12,5,7,wood)
 part(chest,C(0,5,-4)*A(-.27,0,0),V(12,6,2),brass)
 box(chest,0,2.6,0,11,.8,6,glow,"light")
 for _,k in {-4,4} do box(chest,k,0,0,1.3,5.3,7.5,brass) end
 for j=1,22 do
  local cf=C(4.9*cos(j*2),3.2+(j%4)*.4,2*sin(j*3))*A(.3*j,0,pi/2)
  part(chest,cf,V(.55,1.94,1.94),if j%3==0 then glow else brass,"c").Material=Enum.Material.Neon
 end
 -- Raised stern cabin with amber portholes.
 box(ship,26,17,0,19,13,23,oak)
 wet(box(ship,26,24,0,23,2,26,brass),12,.3)
 for j=0,2 do
  local x=20+j*6
  box(ship,x,18,11.8,5.2,7,1,dark)
  box(ship,x,18,12.4,3.9,5.5,.5,glow,"light")
  box(ship,x,18,12.8,.63,6,.44,wood)
 end
 local mast=group(ship,"Mast",C(3,11,0)*A(0,0,-.19))
 rod(mast,V(),V(0,48,0),3.1,oak)
 rod(mast,V(-24,37,0),V(23,37,0),2.1,wood)
 for _,v in {3,35,41,46} do rod(mast,V(0,v,0),V(0,v+1,0),3.7,brass) end
 rod(mast,V(0,44,0),V(-41,5,1),.55,dark)
 rod(mast,V(0,44,0),V(27,10,1),.55,dark)
 local function cloth(a,b,c)
  local diff=a-b
  part(mast,C((a+b)*.5)*A(math.atan2(diff.Z,diff.Y),0,0),V(3.84,diff.Magnitude+.16,.85),c)
 end
 for i=-5,5 do
  if i==3 then continue end
  local x=i*3.8
  local hem=({19,15,12,14,12,18,23,28,37,21,16})[i+6]
  local middle=V(x,29,5+cos(i*.42)*2)
  local c=if i==-5 or i==5 then "EC5141" else cream
  cloth(V(x,36.7,1),middle,c)
  cloth(middle,V(x,hem,3),c)
 end
 -- Hanging anchor, with forged points and a rope running up to the bow.
 local anchor=group(ship,"Anchor",C(-24,2,17)*A(0,0,-.38))
 hoop(anchor,0,10,0,2.1,1.2,iron)
 rod(anchor,V(0,12,0),V(-2,17,-6),1,cream)
 rod(anchor,V(0,-10,0),V(0,9,0),2.1,iron)
 rod(anchor,V(-6,5,0),V(6,5,0),2,iron)
 for _,s in {-1,1} do
  rod(anchor,V(0,-10,0),V(6*s,-7,0),2.45,iron)
  rod(anchor,V(6*s,-7,0),V(8*s,-3,0),2.45,iron)
  part(anchor,C(8*s,-3,0)*A(0,0,.72),V(3.5,3.5,2.5),iron)
 end
 fan(ship,C(28,23,5),2.5,"FF6162")
 fan(ship,C(-30,15,4),1.7,"E75799")
 -- Survey craft. Bow points left, just enough turn to show the pressure dome.
 local sub=group(root,"Sub",C(135,75,-85)*A(0,-.34,.04))
 local yellow="FFCE18"
 oval(sub,1,0,0,31,15,14,yellow)
 oval(sub,1,-2,0,28,11.5,13,"F79019")
 rod(sub,V(-9.5,0,0),V(-7.5,0,0),13.6,iron)
 oval(sub,-9,0,0,13,12.6,12.6,"1776A3")
 oval(sub,-10,1,0,11.6,10.6,12,aqua)
 oval(sub,-12,3,4,3.5,1.4,1.5,"CFFFFF")
 for i=0,2 do
  local x,z=i*5-4,6.7-.2*math.abs(i-1)
  rod(sub,V(x,0,z-.6),V(x,0,z+.5),4.2,iron)
  rod(sub,V(x,0,z+.5),V(x,0,z+.7),3.1,"53DCEC")
  oval(sub,x-.44,.54,z+.8,1.15,.74,.4,cream)
 end
 box(sub,1,7,0,8,4,6,yellow)
 box(sub,1,9.2,0,9,1,7,iron)
 rod(sub,V(0,9,0),V(0,13,0),1.85,yellow)
 rod(sub,V(1,13,0),V(-3,13,0),2.1,yellow)
 rod(sub,V(-3,13,0),V(-3.6,13,0),2.4,iron)
 for _,s in {-1,1} do
  rod(sub,V(-8,-8,s*4),V(9,-8,s*4),1,iron)
  for _,x in {-5,6} do rod(sub,V(x,-4,s*3),V(x,-8,s*4),.9,iron) end
  rod(sub,V(-10,-4,s*5),V(-13,-4,s*5),2.9,iron)
  rod(sub,V(-13,-4,s*5),V(-13.5,-4,s*5),2.4,glow).Material=Enum.Material.Neon
 end
 box(sub,13,0,0,4,14,1.8,"FF682D")
 rod(sub,V(13,0,0),V(18,0,0),3.3,iron)
 for i=1,3 do part(sub,A(i*2*pi/3,0,0)*C(17,3,0),V(1.8,7,2.5),brass,"o") end
end
