return function(root,kit)
 local V,C,A=Vector3.new,CFrame.new,CFrame.Angles
 local ship=Instance.new("Model",root)
 ship.Name="Rocket"
 local k=kit(ship)
 local ink,red,white,gold,ice="182954","FF5024","F2F7FF","FFA315","8C9BC0"
 local function drum(y,w,h,c) return k.disc(0,y,0,w,h,c) end
 local hull=drum(26,16,38,white)
 ship.PrimaryPart=hull
 for _,t in {{5,14,5,ink},{8,16.3,3,red},{11,16.2,1,ink},{16,16.1,.32,ice},
  {33,16.1,.42,ice},{39,16.2,7,ink},{44,16.2,2,gold},{46,15.8,2,white}} do drum(unpack(t)) end
 k.box(0,46,0,15.9,29,15.9,white,"Fairing",Enum.PartType.Ball)
 k.box(0,50,0,13.15,23,13.15,red,"Tip",Enum.PartType.Ball)
 drum(54,12.48,.7,gold)
 local function radial(a,y,r) return C(0,y,0)*A(0,a,0)*C(0,0,r) end
 for i=1,8 do
  local a=i*math.pi/4
  k.glow(0,0,0,4,3,.8,"43C8FF","Port").CFrame=radial(a,39,7.8)
  k.box(0,0,0,.2,13,.22,ice).CFrame=radial(a+.38,25,8)
 end
 for i=1,4 do
  local a=i*math.pi/2
  local fin=k.box(0,0,0,2.3,14,8,red,"Fin",Enum.PartType.Wedge)
  fin.CFrame=radial(a,11,11)*A(0,math.pi,0)
  k.box(0,0,0,2.4,2,8,ink).CFrame=radial(a,4,11)
  k.box(0,0,0,2.6,3,2.8,gold).CFrame=radial(a,4.5,14)
  local badge=k.box(0,0,0,6,7,.55,ink)
  badge.CFrame=radial(a,25,8)
  local label=k.panel(badge,Enum.NormalId.Back,150,155)
  label.Text="M7" label.TextColor3=Color3.new(1,1,1)
  k.box(0,0,0,6,1,.57,red).CFrame=radial(a,21.7,8)
  local v=radial(a+.785,0,4).Position
  for _,t in {{3,3.5,3,ice},{1.6,4.4,2,ink},{.5,5,1,ice},{0,4,.35,gold}} do
   k.disc(v.X,t[1],v.Z,t[2],t[3],t[4])
  end
  local p=k.glow(v.X,-6,v.Z,5,20,5,"FF781C","Exhaust",Enum.PartType.Ball)
  p.Transparency=1
 end
 local core=k.glow(0,-12,0,10,41,10,"FFE783","Plume",Enum.PartType.Ball)
 core.Transparency=1
 local light=Instance.new("PointLight",core)
 light.Color=Color3.fromRGB(255,113,33)
 light.Range=42 light.Enabled=false
 for i=1,3 do
  local jet=k.glow(0,-14-7*i,0,12-i*2,19,12-i*2,({"FFFDD9","FFA228","FF5121"})[i],"Exhaust",Enum.PartType.Ball)
  jet.Transparency=1
 end
 local cam=Instance.new("Attachment",hull)
 cam.Name="RocketCam"
 cam.CFrame=A(0,0,-math.pi/2)*CFrame.lookAt(V(10,9,-10),V(105,-142,24))
 ship:PivotTo(C(-173,-2,-101)*A(0,.25,math.pi/2))
 -- Hull pivot is a cylinder. Use the upright model pivot for flight.
 ship.PrimaryPart=nil
 ship.WorldPivot=C(-173,-28,-101)
 ship:ScaleTo(1.18)
 local g=kit(root)
 local wash=g.disc(-173,-27.45,-101,46,.25,"FF9827")
 wash.Name="LandingWash" wash.Material=Enum.Material.Neon wash.Transparency=1
 for _,x in {-196,-190} do g.box(x,-6,-101,2,48,3,red) end
 for i=0,5 do
  local y=-27+i*7
  g.line(V(-196,y,-101),V(-190,y+7,-101),1,white)
  g.box(-193,y,-101,8,.8,5,ink)
 end
 for _,y in {-15,12} do
  local arm=Instance.new("Model",root)
  arm.Name="LaunchArm"
  local h=kit(arm)
  h.box(-188,y,-101,10,2,4,gold)
  h.line(V(-193,y,-98),V(-187,y-5,-98),.8,ink)
  h.line(V(-187,y-5,-98),V(-183,y,-98),.8,ink)
  h.glow(-184,y,-98,2,1,1,"FF5124","Beacon")
  arm.WorldPivot=C(-193,y,-101)
 end
 g.glow(-193,18,-101,4,1,3,"FF4824","Beacon")
end
