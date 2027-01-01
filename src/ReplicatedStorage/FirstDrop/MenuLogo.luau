-- Shared art and button treatment for the home screen and its panels.
local F=script.Parent
local U,S=require(F.UIKit),require(F.Style)
local impact,sounds=require(F.Impact),require(F.UISounds)
local at,px=UDim2.fromScale,UDim2.fromOffset
local M={}
local function box(p,x,y,w,h,c,r)
 local a=U.new("Frame",p,"Shape")
 a.AnchorPoint=Vector2.one*.5
 a.Position=at(x,y)
 a.Size=at(w,h)
 a.BackgroundColor3=c
 a.BackgroundTransparency=0
 if r then Instance.new("UICorner",a).CornerRadius=UDim.new(r,0) end
 return a
end
function M.icon(p,key,x,y,d)
 local g=U.new("Frame",p,key)
 g.AnchorPoint=Vector2.one*.5
 g.Position=at(x,y)
 g.Size=px(d,d)
 local ink=S.dark[3]
 local function shape(cx,cy,w,h,c,r)
  box(g,cx,cy,w+.117,h+.117,ink,r)
  return box(g,cx,cy,w,h,c,r)
 end
 if key=="PARTY" then
  for i=1,2 do
   local a=i==1
   local u=a and .74 or .32
   shape(u,.76,a and .42 or .51,.24,S.white,.46)
   shape(u,a and .385 or .294,a and .26 or .34,a and .26 or .34,S.white,.5)
  end
 elseif key=="SHOP" then
  shape(.5,.6,.74,.61,S.hot[1],.12)
  box(g,.5,.24,.47,.4,ink,.46)
  box(g,.5,.24,.29,.21,S.black,.46)
  box(g,.5,.43,.3,.18,S.hot[1])
  box(g,.5,.83,.63,.047,S.yellow)
 elseif key=="ME" then
  shape(.5,.5,.8,.8,S.yellow,.25)
  for i=-1,1,2 do box(g,.5+i*.156,.4,.094,.20,ink,.5) end
  box(g,.5,.629,.47,.279,ink,.5)
  box(g,.5,.56,.35,.22,S.yellow,.5)
 elseif key=="SPIN" then
  box(g,.5,.5,1,1,ink,.5)
  for i=0,35 do
   local a=math.rad(i*10)
   box(g,.5+.205*math.sin(a),.5-.205*math.cos(a),.10,.44,({S.yellow,S.red,S.white,S.green,S.grey,S.hot[1]})[i//6+1]).Rotation=i*10
  end
  shape(.5,.5,.115,.115,S.white,.5)
 elseif key=="SETTINGS" then
  for i=0,3 do box(g,.5,.5,.194,.96,S.white,.15).Rotation=45*i end
  box(g,.5,.5,.78,.78,S.white,.5)
  box(g,.5,.5,.32,.32,S.black,.5)
 elseif key=="Shield" then
  for i,c in {ink,S.yellow,S.black,S.top} do
   local d1=.82-i*.069
   box(g,.5,.51,d1,d1,c,.14).Rotation=45
   box(g,.5,.38,d1*1.31,d1*.72,c,.12)
  end
  U.tower(g,.5,.49,d*.52)
 end
 return g
end

function M.button(p,key,label,x,y,w,h,action,heavy)
 local b,f=U.button(p,key,action or function() end,heavy)
 b.AnchorPoint=Vector2.one*.5
 b.Position=at(x,y)
 b.Size=at(w,h)
 local title=U.text(f,"Title",label,.5,.46,.92,1,24,if heavy then S.white else S.yellow,heavy)
 local function focus(on)
  if on and b.Interactable then sounds.hover() end
  b.Cap.Edge.ImageColor3=if on then S.white elseif heavy then S.hot[3] elseif key=="PARTY" or key=="SPIN" or key=="SHOP" or key=="ME" then S.yellow else S.dark[3]
  f.Shine.ImageColor3=if on then S.yellow else S.white
 end
 b.MouseEnter:Connect(function() focus(true) end)
 b.MouseLeave:Connect(function() focus(false) end)
 b.SelectionGained:Connect(function() focus(true) end)
 b.SelectionLost:Connect(function() focus(false) end)
 local function press()
  if not b.Interactable or impact.reduced then return end
  local sweep=f.Plate:Clone()
  sweep.Name="Sweep"
  sweep.UIGradient:Destroy()
  sweep.ImageTransparency=if heavy then .28 else .62
  local shine=Instance.new("UIGradient",sweep)
  local k=NumberSequenceKeypoint.new
  shine.Transparency=NumberSequence.new({k(0,1),k(.38,1),k(.5,0),k(.62,1),k(1,1)})
  shine.Rotation=18
  shine.Offset=Vector2.new(-.8,0)
  sweep.Parent=f
  U.tween(shine,.22,{Offset=Vector2.new(.8,0)})
  game.Debris:AddItem(sweep,.24)
  if heavy then U.burst(f) end
 end
 b.MouseButton1Down:Connect(press)
 b.InputBegan:Connect(function(input) if input.KeyCode==Enum.KeyCode.ButtonA then press() end end)
 return b,title,f
end

function M.logo(p)
 local logo=U.new("Frame",p,"Logo")
 logo.AnchorPoint=Vector2.one*.5
 logo.Position=at(.52,.5)
 logo.Size=at(.96,.96)
 for i,str in {"DROP","ANYTHING!"} do
  local function layer(name,color,dx,dy)
   local a=U.text(logo,name,str,if i==1 then .332 else .5,if i==1 then .242 else .719,if i==1 then .667 else 1,.66,88,color,true)
   a.Position+=px(dx,dy)
   a.Rotation=-4
   a.TextScaled=true
   a.TextWrapped=false
   a.UIStroke.Thickness=if dx==0 then 1 else 4
   return a
  end
  layer("Extrusion",if i==1 then S.dark[3] else S.hot[2],3,5)
  layer("Type",if i==1 then S.white else S.yellow,0,0)
 end
 return logo
end
return M
