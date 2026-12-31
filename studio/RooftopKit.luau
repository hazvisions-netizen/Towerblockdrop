return function(root)
local V,C,A,H=Vector3.new,CFrame.new,CFrame.Angles,Color3.fromHex
local rng=Random.new(128)
local ink,iron,cream,hot,gold,aqua="282445","526093","FFE1BA","FF5864","FFB347","40ECF1"

local function box(x,y,z,w,h,d,c,name,shape)
 local p=Instance.new("Part")
 p.Name=name or "Block"
 p.Anchored=true p.Locked=true p.CanCollide=false p.CanQuery=false p.CanTouch=false
 p.CastShadow=math.abs(x)<105 and y>3 and math.abs(z)<54 and w*h*d>65 and h>1 and not shape
 p.Color=H(c)
 p.Material=Enum.Material.SmoothPlastic
 if shape==Enum.PartType.Ball then
  Instance.new("SpecialMesh",p).MeshType=Enum.MeshType.Sphere
 elseif shape then p.Shape=shape end
 p.Size=V(w,h,d) p.CFrame=C(x,y,z)
 p.Parent=root

 return p
end
local function glow(...)
 local p=box(...)
 p.CastShadow=false
 p.Material=Enum.Material.Neon
 return p
end
local function disc(x,y,z,r,h,c)
 local p=box(x,y,z,h,r,r,c,"Drum",Enum.PartType.Cylinder)
 p.CFrame*=A(0,0,math.pi/2)
 return p
end
local function line(a,b,w,c)
 local p=box(0,0,0,w,w,(b-a).Magnitude,c)
 p.CFrame=CFrame.lookAt((a+b)/2,b)
 p.CastShadow=false
 return p
end
local function panel(p,face,w,h)
 local g=Instance.new("SurfaceGui",p)
 g.Face=face g.CanvasSize=Vector2.new(w,h) g.LightInfluence=0
 g.SizingMode=Enum.SurfaceGuiSizingMode.FixedSize
 local l=Instance.new("TextLabel",g)
 l.Size=UDim2.fromScale(1,1) l.BackgroundTransparency=1 l.Text=""
 l.BorderSizePixel=0 l.Font=Enum.Font.FredokaOne l.TextScaled=true
 return l
end
local function sign(p,s,c)
 local l=panel(p,Enum.NormalId.Back,420,100)
 l.Text=s l.TextColor3=H(c)
end
-- City blocks. Each window field is a single typeset surface, with unlit offices.
local function windows(p,cols,rows,c,side)
 if p.Position.Z< -420 or math.abs(p.Position.X)>280 or p.Position.Y< -155 then return end
 local t={}
 for i=1,rows do
  local row=""
  for j=1,cols do row..=if rng:NextNumber()<.52 then "█ " else "  " end
  t[i]=row
 end
 local l=panel(p,side or Enum.NormalId.Back,cols*16,rows*24)
 l.Text=table.concat(t,"\n") l.Font=Enum.Font.Code l.TextColor3=H(c)
 l.LineHeight=1.45 l.Parent.MaxDistance=245 l.Parent.Brightness=.65
end
local function block(x,z,top,w,d,color,light)
 local p=box(x,(top-220)/2,z,w,top+220,d,color,"City")
 local rows=math.max(2,math.floor((top+220)/7))
 windows(p,math.floor(w/3.8),rows,light)
 if math.abs(x)>65 then windows(p,math.floor(d/3.8),rows,light,if x<0 then Enum.NormalId.Right else Enum.NormalId.Left) end
 return p
end
 return {box=box,glow=glow,disc=disc,line=line,panel=panel,sign=sign,block=block,rng=rng}
end
