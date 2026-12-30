local F=script.Parent
local part=require(F.Parts)
local M=require(F.Materials)
local V=Vector3.new

local function floor(o,i,key)
 local m=Instance.new("Model")
 m.Name=key
 local t=M[key]
 local function b(x,y,z,w,h,d,c,mat,name)
  return part(m,o+V(x,y,z),V(w,h,d),c or t.color,mat or t.surface,name)
 end
 local dark="35475F"
 for _,x in {-5.5,5.5} do for _,z in {-5.5,5.5} do
  b(x,1.5,z,1.3,3,1.3,nil,nil,"Support")
  b(x,.25,z,1.55,.5,1.55,dark,"Metal","Trim")
 end end
 if key=="Bamboo" then
  for _,x in {-3.8,3.8} do
   b(x,1.8,0,.34,3.6,.34,"9CBF48","Wood","Support")
   b(x,2.8,0,.3,.3,8.4,"C8A05A","Wood","Support")
  end
  for _,z in {-3.8,3.8} do b(0,2.3,z,7.6,.26,.26,"789C3E","Wood","Support") end
 elseif key=="Wood" then
  for _,x in {-4,4} do
   b(x,1.7,0,.42,3.4,.42,"B96F3A","Wood","Support")
   b(x*.65,1.65,-5.45,5.8,.4,.44,"B96F3A","Wood","Support").CFrame*=CFrame.Angles(0,0,-math.sign(x)*.46)
   b(x*.65,1.65,5.45,5.8,.4,.44,"B96F3A","Wood","Support").CFrame*=CFrame.Angles(0,0,math.sign(x)*.46)
  end
  for _,z in {-4.1,4.1} do b(0,.18,z,9,.36,.5,"8E502F","Wood","Trim") end
 elseif key=="Brick" then
  for _,x in {-4.9,-1.65,1.65,4.9} do
   b(x,1.7,0,1,3.4,1,"B74435","Brick","Support")
   b(x,1.35,0,1.08,.12,1.08,"F4A174","Concrete","Trim")
  end
  for _,z in {-4.6,4.6} do b(0,3.05,z,9.8,.38,.45,"E47755","Brick","Support") end
 elseif key=="Steel" then
  for _,x in {-4.8,4.8} do
   b(x,1.5,0,.38,3,.38,"5279B1","Metal","Support")
   b(x,2.9,0,.8,.24,10.2,"9BC7F0","Metal","Support")
  end
  for _,z in {-4.3,0,4.3} do
   b(0,2.65,z,9.6,.2,.38,"4B6B9B","Metal","Support")
   b(0,1.55,z*1.28,10.4,.34,.38,"30558E","Metal","Support").CFrame*=CFrame.Angles(0,0,.25*(-1)^i)
  end
 elseif key=="Concrete" then
  for _,x in {-4.6,4.6} do
   b(x,1.6,0,1.8,3.2,1.8,"AAA99E","Concrete","Support")
   b(x,2.95,0,2.15,.32,2.15,"EEE8D9","Concrete","Trim")
  end
  for _,z in {-4.25,4.25} do b(0,2.55,z,7.2,.35,.5,"BDB9AE","Concrete","Support") end
 else
  for _,x in {-4.8,4.8} do
   b(x,1.5,0,.8,3,.8,"19A98C","SmoothPlastic","Support")
   b(x,2.7,0,.55,.45,9.8,"75E5CB","SmoothPlastic","Support")
  end
  for _,z in {-4,0,4} do b(0,2.35,z,9.6,.24,.38,"168E7A","SmoothPlastic","Support") end
 end
 -- DA-081 signature details on visible faces, readable at phone scale. Named Trim so impact animation moves them.
 -- Footprint (13 x 13), height (4) and the server hitboxes are unchanged. Keep before the deck: the number sign uses the last part.
 if key=="Bamboo" then
  for _,x in {-3.8,3.8} do for _,y in {1,2.3} do b(x,y,0,.46,.14,.46,"D6E89A","Wood","Trim") end end -- node rings
 elseif key=="Brick" then
  for _,x in {-4.9,-1.65,1.65,4.9} do b(x,2.4,0,1.08,.12,1.08,"F4A174","Concrete","Trim") end -- second mortar course
 elseif key=="Concrete" then
  for _,x in {-4.6,4.6} do b(x,.22,0,2.4,.44,2.4,"8F8D84","Concrete","Trim") end -- cast plinths
 elseif key=="Steel" then
  for _,s in {-1,1} do b(3.85*s,3.1,6.53,4.5,.26,.08,"FFC83D","SmoothPlastic","Trim") end -- hazard edge either side of the number
 elseif key=="Rubber" then
  for _,x in {-5.9,5.9} do for _,z in {-5.9,5.9} do b(x,1.7,z,1.3,1.3,1.3,"75E5CB","SmoothPlastic","Trim").Shape=Enum.PartType.Ball end end -- squishy bumpers on the corner posts
 end
 local count=if key=="Wood" then 6 elseif key=="Brick" then 4 elseif key=="Bamboo" then 5 else 2
 local shade=key=="Wood" or key=="Bamboo" or key=="Brick"
 local alt=Color3.fromHex(t.color):Lerp(Color3.new(0,0,0),.13):ToHex()
 for k=1,count do b(-6.5+(k-.5)*13/count,3.48,0,13/count-.07,1,13,if shade and k%2==0 then alt else nil,nil,"Deck") end
 b(0,3.44,6.54,2.2,1.06,.12,"20344B","Metal","Trim")
 local gui=Instance.new("SurfaceGui")
 gui.Face=Enum.NormalId.Back
 gui.CanvasSize=Vector2.new(180,90)
 gui.Parent=m:GetChildren()[#m:GetChildren()]
 local l=Instance.new("TextLabel")
 l.Size=UDim2.fromScale(1,1)
 l.BackgroundTransparency=1
 l.Text=tostring(i)
 l.TextScaled=true
 l.Font=Enum.Font.FredokaOne
 l.TextColor3=Color3.new(1,1,1)
 l.Parent=gui
 m.WorldPivot=CFrame.new(o)
 return m
end

local function payload(id)
 local m=Instance.new("Model")
 m.Name="Payload"
 local function b(x,y,z,w,h,d,c,mat,name)
  return part(m,V(x,y,z),V(w,h,d),c,mat,name)
 end
 -- DA-080: lifting points named "Rig"; Effects hangs crane cables from them. Visual only, damage comes from Objects.
 local function rig(x,y,z)
  b(x,y-.12,z,.7,.24,.7,"20344B","Metal","Trim")
  local eye=b(x,y+.18,z,.16,.6,.6,"C9CED6","Metal","Rig")
  eye.Shape=Enum.PartType.Cylinder
 end
 if id==1 then
  b(0,2,0,4,4,4,"38344B").Shape=Enum.PartType.Ball
  for _,v in {V(-.42,2.7,1.76),V(.42,2.7,1.76),V(0,1.88,1.94)} do
   local stud=part(m,v,V(.43,.43,.43),"100E1E")
   stud.Shape=Enum.PartType.Ball
  end
  local band=b(0,2,0,.5,4.06,4.06,"E45C42","SmoothPlastic","Trim") -- red band reads as a bowling ball at range
  band.Shape=Enum.PartType.Cylinder
  band.CFrame*=CFrame.Angles(0,0,math.pi/2)
  rig(0,4.05,0)
 elseif id==2 then
  b(0,.68,0,10,.64,5,"63332E","Wood","Trim")
  b(0,1.28,0,8.7,1.1,4.25,"C83236","Fabric","Trim")
  b(0,2.35,-1.6,8.65,2.7,1.25,"A92332","Fabric","Trim")
  for _,s in {-1,1} do
   b(4.5*s,1.55,0,1.3,2.55,5,"E34A49","Fabric","Trim")
   b(1.95*s,1.95,.55,3.7,1.05,3.55,"EF6460","Fabric","Trim")
   b(1.95*s,2.7,-1.58,3.7,2.6,1.22,"C9343C","Fabric","Trim")
   for _,z in {-2,2} do b(4*s,.25,z,.68,.5,.68,"452F27","Wood","Trim") end
  end
  for _,x in {-2.8,-1.4,0,1.4,2.8} do
   b(x,1.84,2.34,.09,.12,.08,"FFD2A0","SmoothPlastic","Trim")
   b(x,2.55,-.91,.09,.12,.08,"FFD2A0","SmoothPlastic","Trim")
  end
  for _,s in {-1,1} do rig(4.5*s,2.95,0) end -- two-point sling on the armrests
 elseif id==3 then
  b(0,.48,0,5,.96,3.6,"303E51","Metal","Trim")
  b(0,1.25,0,4.5,.72,3.3,"52677D","Metal","Trim")
  b(-.3,2.15,0,2.7,1.75,2.7,"53677C","Metal","Trim")
  b(-.25,3.02,0,3.6,.48,3.05,"34465D","Metal","Trim")
  b(0,3.21,0,6,1.12,3.4,"32465C","Metal","Trim")
  b(0,3.84,0,6.16,.32,3.6,"B4C4D1","Metal","Trim")
  local horn=b(-4.22,3.4,0,2.6,1.12,2.56,"53677C","Metal","Trim")
  horn.Shape=Enum.PartType.Wedge
  horn.CFrame*=CFrame.Angles(0,math.pi/2,math.pi)
  b(0,.89,1.74,4.3,.12,.12,"B4C4D1","Metal","Trim")
  b(1.6,3.86,0,.5,.06,.5,"1C2633","Metal","Trim") -- hardy hole on the face
  rig(-.6,4.1,0)
 elseif id==4 then
  b(0,.3,0,3.6,.6,3.6,"2E3238","Metal","Trim")
  b(0,.75,0,3.3,.35,3.3,"777E88","Metal","Trim")
  b(0,2,0,3.2,3.6,3.2,"4A4F57","Metal","Trim")
  b(0,2,1.62,2.9,3.1,.12,"6B727C","Metal","Trim")
  b(0,2.6,1.72,.9,.9,.1,"C9CED6","Metal","Trim").Shape=Enum.PartType.Ball
  for _,x in {-1,1} do for _,y in {1,3} do b(x*1.05,y,1.7,.16,.16,.12,"D9B765","Metal","Trim").Shape=Enum.PartType.Ball end end
  for _,y in {1.1,2.9} do b(-1.62,y,1.62,.22,.6,.22,"2E3238","Metal","Trim") end -- hinges
  b(.75,1.7,1.74,.12,.7,.12,"C9CED6","Metal","Trim") -- handle
  rig(0,3.95,0)
 elseif id==5 then -- DA-047 MATTRESS: wide, soft, buttoned
  b(0,.9,0,9.4,1.8,6.2,"8FB8E8","Fabric","Trim")
  b(0,1.9,0,9,.5,6,"C9E2FA","Fabric","Trim")
  for _,z in {-2.1,0,2.1} do b(0,2.25,z,9.1,.12,.18,"5C86B8","Fabric","Trim") end
  for _,x in {-3.2,0,3.2} do b(x,2.2,3.02,.5,.5,.16,"F5F7FA","SmoothPlastic","Trim") end
  for _,s in {-1,1} do rig(3.8*s,2.3,0) end -- two-point sling
 elseif id==6 then -- DA-047 KETTLEBELL: small, dense ball with a handle
  b(0,1.6,0,3.2,3.2,3.2,"3A3F47","Metal","Trim").Shape=Enum.PartType.Ball
  for _,x in {-.9,.9} do b(x,3.35,0,.36,1.3,.36,"3A3F47","Metal","Trim") end
  b(0,4,0,2.1,.4,.4,"3A3F47","Metal","Trim")
  b(0,1.6,1.5,1.2,.5,.3,"FFC83D","SmoothPlastic","Trim") -- weight plate label
  local eye=b(0,4.35,0,.16,.5,.5,"C9CED6","Metal","Rig") -- hook straight through the handle
  eye.Shape=Enum.PartType.Cylinder
 else
  b(0,2,0,4,4,4,"38344B").Shape=Enum.PartType.Ball
 end
 m.WorldPivot=CFrame.identity
 return m
end

return {floor=floor,payload=payload}
