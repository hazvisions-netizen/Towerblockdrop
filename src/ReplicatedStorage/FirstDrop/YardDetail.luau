-- Local trim only. Never change the shared DropYard or its collisions.
local plots=require(script.Parent.Plots)
local part=require(script.Parent.Parts)
local V=Vector3.new
local folder=Instance.new("Folder",workspace)
folder.Name="Showground"
local function box(at,size,hex)
 return part(folder,at,size,hex)
end
local gold,navy,orange,white="FFC83D","20344B","FA732E","FFF4D6"
-- DA-029 crate_stack and jersey_barrier box primitives from Haz's props.py
-- (0bc6de3), remapped Blender Z-up to Y-up with the source 2.5 scale.
local function pallet(o)
 local function add(x,y,z,w,d,h,c)
  box(o+V(x,z,-y)*2.5,V(w,h,d)*2.5,c)
 end
 for _,x in {-1.2,0,1.2} do add(x,0,.1,.4,2.4,.2,"DAD4C6") end
 for _,y in {-1,0,1} do add(0,y,.3,3,.4,.2,"DAD4C6") end
 for _,x in {-.75,.75} do add(x,0,.95,1.4,1.2,1.1,"EFA153") end
 add(0,0,2.05,1.4,1.2,1.1,"DAD4C6")
end
for _,x in {-74,-38,38,74} do pallet(V(x,4,-20)) end
for _,x in {-65,-45,45,65} do
 local o=V(x,4,24)
 box(o+V(0,.275,0)*2.5,V(4,.55,.9)*2.5,gold)
 box(o+V(0,.775,0)*2.5,V(4,.45,.45)*2.5,gold)
 box(o+V(0,.66,0)*2.5,V(4,.14,.47)*2.5,navy)
end
for _,s in {-1,1} do
 box(V(0,2.2,s*41),V(165,3,.8),navy)
 box(V(0,3.84,s*41),V(165,.32,1),orange)
 box(V(82*s,2.2,0),V(1,3,82),navy)
 for x=-75,75,15 do
  box(V(x,2,s*41.6),V(3,4,1.6),"36475C")
  box(V(x,3.5,s*41.6),V(3.1,.52,1.7),gold)
 end
end
local bays={}
for i,o in plots do
 local trim=box(o+V(0,.13,9),V(18,.18,.53),navy)
 for _,s in {-1,1} do
  box(o+V(9*s,.4,9),V(1.1,.85,1.1),navy)
  box(o+V(9*s,.91,9),V(.86,.22,.86),gold)
  box(o+V(7*s,.08,7.5),V(2,.16,.4),orange)
 end
 -- Bolt-on crane collars, pulley cap and contrasting counterweight.
 box(o+V(-9,4,-11),V(4.6,1,3),orange)
 box(o+V(-9,52,-11),V(5,4,4),navy)
 box(o+V(-9,54,-11),V(5.2,.62,4.2),gold)
 box(o+V(0,49.2,0),V(1.2,.45,1.2),orange)
 local anchor=box(o+V(0,1,7.8),V(.1,.1,.1),navy)
 anchor.Transparency=1
 local tag=Instance.new("BillboardGui",anchor)
 tag.Size=UDim2.fromScale(12,1.9)
 tag.MaxDistance=240
 tag.LightInfluence=0
 local label=Instance.new("TextLabel",tag)
 label.Size=UDim2.fromScale(1,1)
 label.TextScaled=true
 label.Font=Enum.Font.FredokaOne
 label.BorderSizePixel=0
 Instance.new("UICorner",label).CornerRadius=UDim.new(.28,0)
 bays[i]={tag=tag,label=label,trim=trim,anchor=anchor}
end
local impact=require(script.Parent.Impact)
local previous
return function(state,uid)
 local occupied={}
 local winners=0
 for _,r in state.rows do
  occupied[r.plot]=r
  if state.phase=="RESULTS" and r.rank==1 and r.hit.alive>0 then winners+=1 end
 end
 for i,b in bays do
  local r=occupied[i]
  local mine=r and r.id==uid
  local won=r and state.phase=="RESULTS" and r.rank==1 and r.hit.alive>0
  local accent=if won then gold elseif mine then "FFD455" elseif r then "2359AC" else "69798E"
  local owner=r and game.Players:GetPlayerByUserId(r.id)
  local gear=if owner then {
   Badge=owner:GetAttribute("DropBadge")==true,
   Trim=owner:GetAttribute("DropTrim")==true,
   Burst=owner:GetAttribute("DropBurst")==true,
  } else {}
  if gear.Trim and not won then accent="48E6CE" end
  b.trim.Color=Color3.fromHex(accent)
  b.tag.Enabled=r~=nil
  if not r then continue end
  b.label.Text=(if gear.Badge then "◆ " else "")..(if won then "★ " else "")..(if mine then "YOU" elseif #r.name>13 then r.name:sub(1,12).."…" else r.name)
  b.label.TextColor3=Color3.fromHex(if won or mine or gear.Trim then navy else white)
  b.label.BackgroundColor3=b.trim.Color
  if won and previous~="RESULTS" and not impact.reduced then
   for _,side in {-1,1} do
    for k=1,math.min(12,math.floor(24/winners)) do
     local pos=plots[i]+V(6.5*side,1,k%5-2)
     local p=box(pos,V(.46,.86,.16),(if gear.Burst then {"48E6CE","FF91CB",white} else {gold,orange,white})[k%3+1])
     p.CastShadow=false
     local endPos=pos+V(side*(k%4-1),7+k*.9,2)
     game:GetService("TweenService"):Create(p,TweenInfo.new(.48+k*.045,Enum.EasingStyle.Quad),{
      CFrame=CFrame.new(endPos)*CFrame.Angles(k,1,k*.5),Transparency=.75
     }):Play()
     game.Debris:AddItem(p,1)
    end
   end
  end
 end
 previous=state.phase
end
