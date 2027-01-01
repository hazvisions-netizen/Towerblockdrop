-- Local Studio plugin module. Only the marked offline copy owns generated worlds.
local ss,L,T=game.ServerStorage,game.Lighting,workspace.Terrain
local V,C,rgb=Vector3.new,CFrame.new,Color3.fromRGB
local function data()
 if game.PlaceId==0 and game.GameId==0 and game.RunService:IsEdit()
  and workspace:GetAttribute("DropAnythingViewer")=="DA-150" then return ss:FindFirstChild("MapViewer") end
end
local function clear(parent,class)
 for _,v in parent:GetChildren() do if v:IsA(class) then v:Destroy() end end
end
local function light(base,m)
 clear(L,"PostEffect") clear(L,"Sky") clear(L,"Atmosphere") clear(T,"Clouds")
 for k,v in base:GetAttributes() do L[k]=v end
 for _,v in base:GetChildren() do v:Clone().Parent=if v:IsA("Clouds") then T else L end
 -- DropClient daylight, followed by MapClient's day override.
 L.ClockTime=14 L.Brightness=2.7 L.Ambient=rgb(102,107,133) L.OutdoorAmbient=rgb(143,148,167)
 L.GlobalShadows=true L.ShadowSoftness=.48 L.ColorShift_Top=rgb(18,10,3)
 if not m then
  clear(L,"Atmosphere") clear(T,"Clouds")
  local sky=L:FindFirstChildOfClass("Sky")
  if sky then sky.CelestialBodiesShown=false end
  L.FogEnd=100000 L.FogStart=90000 L.ColorShift_Top=Color3.new()
  return
 end
 if not m.client then return end
 local def=require(game.ReplicatedStorage.FirstDrop[m.client])
 for k,v in def.day do L[k]=v end
 local sky=L:FindFirstChildOfClass("Sky") or Instance.new("Sky",L)
 local air=L:FindFirstChildOfClass("Atmosphere")
 local rays=L:FindFirstChildOfClass("SunRaysEffect")
 if m.client=="Sunset" or m.client=="Moon" then
  if rays then rays.Enabled=false end
  sky.CelestialBodiesShown=false
  if m.client=="Sunset" then
   air=air or Instance.new("Atmosphere",L)
   air.Color=rgb(255,179,165) air.Decay=rgb(158,117,193)
   air.Density=.19 air.Offset=.1 air.Haze=1 air.Glare=.1
  else
   if air then air.Density=0 end
   for _,face in {"Bk","Dn","Ft","Lf","Rt","Up"} do sky["Skybox"..face]="rbxassetid://122231124900212" end
  end
 elseif m.client=="Everest" or m.client=="Underwater" then
  clear(L,"Atmosphere") clear(T,"Clouds")
  local snow=m.client=="Everest"
  if snow then sky.SunAngularSize=11 else sky:Destroy() sky=Instance.new("Sky",L) end
  sky.StarCount=0 sky.CelestialBodiesShown=snow
  for _,face in {"Bk","Ft","Lf","Rt"} do sky["Skybox"..face]=if snow then "rbxassetid://133902520272348" else "rbxassetid://132378894176157" end
  sky.SkyboxUp=if snow then "rbxassetid://88253812167299" else "rbxassetid://136036456072744"
  sky.SkyboxDn=if snow then "rbxassetid://117961415757287" else "rbxassetid://89884251463522"
 end
end

local function measure(model)
 local lo,hi,count=math.huge,-math.huge,0
 for _,p in model:GetDescendants() do
  if p:IsA("BasePart") then
   local cf,s=p.CFrame,p.Size
   local dx=(math.abs(cf.XVector.X)*s.X+math.abs(cf.YVector.X)*s.Y+math.abs(cf.ZVector.X)*s.Z)/2
   lo,hi=math.min(lo,p.Position.X-dx),math.max(hi,p.Position.X+dx)
   count+=1
  end
 end
 return lo,hi,count
end
local function sign(parent,m,x)
 local p=Instance.new("Part")
 p.Name=m.id p.Anchored=true p.CanCollide=false p.Transparency=1
 p.Size=V(1660,308,1) p.CFrame=C(x,10,1450)*CFrame.Angles(-math.pi/2,0,0) p.Parent=parent
 local tag=Instance.new("SurfaceGui",p)
 tag.Face=Enum.NormalId.Back tag.CanvasSize=Vector2.new(830,154) tag.SizingMode=Enum.SurfaceGuiSizingMode.FixedSize tag.MaxDistance=50000 tag.AlwaysOnTop=false tag.LightInfluence=0
 local label=Instance.new("TextLabel",tag)
 label.Size=UDim2.fromScale(1,1) label.BackgroundColor3=rgb(20,31,60)
 label.TextColor3=rgb(255,211,68) label.Font=Enum.Font.FredokaOne label.TextSize=78
 label.Text=string.upper(m.name)
 Instance.new("UICorner",label)
end
local function rebuild(d,maps)
 local F=game.ReplicatedStorage.FirstDrop
 local models,plots=require(F.Models),require(F.Plots)
 local worlds=Instance.new("Folder")
 worlds.Name="ViewerWorlds"
 local signs=Instance.new("Folder",worlds)
 signs.Name="Signs"
 local edge=0
 for _,m in maps do
  local w=Instance.new("Model",worlds)
  w.Name=m.id w.WorldPivot=CFrame.identity w:SetAttribute("GeneratedWorld",true)
  local y=d.DropYard:Clone()
  y.Parent=w
  -- Static pad markings and crane collars from YardDetail. No player tags or Impact dependencies.
  local part=require(F.Parts)
  for _,o in plots do
   local navy,gold="20344B","FFC83D"
   part(w,o+V(0,.13,9),V(18,.18,.53),navy)
   for _,s in {-1,1} do
    part(w,o+V(9*s,.4,9),V(1.1,.85,1.1),navy)
    part(w,o+V(9*s,.91,9),V(.86,.22,.86),gold)
    part(w,o+V(7*s,.08,7.5),V(2,.16,.4),"FA732E")
   end
   part(w,o+V(0,4,-11),V(4.6,1,3),"FA732E")
   part(w,o+V(0,58,-11),V(5,4,4),navy)
   part(w,o+V(0,60,-11),V(5.2,.62,4.2),gold)
   part(w,o+V(0,55.2,0),V(1.2,.45,1.2),"FA732E")
  end
  if m.sea then d.Baseplate:Clone().Parent=w else y.Harbor:Destroy() end
  local set=ss.SceneryStore[m.set]:Clone()
  local _,_,n=measure(set)
  assert(n==m.parts,m.id.." count "..n.." expected "..m.parts)
  set.Parent=y.Scenery
  if m.client=="Moon" then
   for _,p in set.Firmament:GetChildren() do p.Transparency=1 end
   local gui=Instance.new("BillboardGui",set.Earth)
   gui.Size=UDim2.fromScale(355,355) gui.ClipsDescendants=false gui.LightInfluence=0
   local img=Instance.new("ImageLabel",gui)
   img.Size=UDim2.fromScale(1,1) img.BackgroundTransparency=1 img.Image="rbxassetid://137529910477633"
  end
  for _,bay in {4,5} do
   for i,kind in {"Concrete","Wood","Brick","Wood","Rubber","Bamboo","Wood","Wood"} do
    models.floor(plots[bay]+V(0,4*(i-1),0),i,kind).Parent=w
   end
  end
  local lo,hi=measure(w)
  local x=edge-lo
  edge=x+hi+180
  w:PivotTo(C(x,0,0))
  w:SetAttribute("X",x)
  sign(signs,m,x)
 end
 worlds:SetAttribute("Width",edge-180)
 for _,parent in {workspace,d} do
  local old=parent:FindFirstChild(worlds.Name)
  if old then old:Destroy() end
 end
 for _,child in d:GetChildren() do
  if child:GetAttribute("GeneratedWorld") or child.Name=="CurrentHarbour" then child:Destroy() end
 end
 worlds.Parent=workspace
end

local function open(action)
 local d=data()
 if not d then return "Viewer file only" end
 local F=game.ReplicatedStorage.FirstDrop
 local maps=require(F.Maps)
 if action=="REBUILD" then rebuild(d,maps) action="ALL MAPS" end
 local worlds=workspace:FindFirstChild("ViewerWorlds")
 if not worlds then return "Press REBUILD" end
 local cam=workspace.CurrentCamera
 local ratio=math.max(.5,cam.ViewportSize.X/math.max(1,cam.ViewportSize.Y))
 local function frame(eye,at,fov)
  cam.Focus=C(at)
  cam.FieldOfView=fov
  cam.CFrame=CFrame.lookAt(eye,at)
 end
 local all=action=="ALL MAPS"
 local selected=worlds:GetAttribute("Selected")
 local view=action
 for _,m in maps do
  if action==m.id then selected=m.id view="BUILD" end
 end
 if not selected and not all then return "Choose a map" end
 for _,m in maps do
  local w=worlds:FindFirstChild(m.id) or d:FindFirstChild(m.id)
  if not w then return "Press REBUILD" end
  if m.client=="Sunset" then
   for _,p in w.DropYard.Scenery[m.set]:GetChildren() do
    if p.Name=="Sky" and p:IsA("BasePart") then
     if not p:GetAttribute("OpacitySaved") then p:SetAttribute("OpacitySaved",p.Transparency) end
     p.Transparency=if all then 1 else p:GetAttribute("OpacitySaved")
     for _,v in p:GetChildren() do if v:IsA("SurfaceGui") then v.Enabled=not all end end
    end
   end
  end
  w.Parent=if all or m.id==selected then worlds else d
 end
 for _,p in worlds.Signs:GetChildren() do p.SurfaceGui.Enabled=all end
 if all then
  worlds:SetAttribute("Selected",nil)
  light(d.Light)
  local width=worlds:GetAttribute("Width")
  local at=V(width/2,0,0)
  frame(at+V(0,1,.21).Unit*math.max(3600,width*.96/ratio),at,64)
  return "ALL MAPS"
 end
 local m
 for _,entry in maps do if entry.id==selected then m=entry end end
 local w=worlds[selected]
 local x=w:GetAttribute("X")
 if action=="BEFORE / AFTER" and selected=="Harbour" then
  local before=d["HARBOUR BEFORE"]
  if before:GetAttribute("Baseline")==d:GetAttribute("Version") then return "No newer harbour" end
  local sc=w.DropYard.Scenery
  local old=sc:FindFirstChild("Before")
  if old then
   old:Destroy()
   d.CurrentHarbour.Name=m.set
   d[m.set].Parent=sc
   return "AFTER"
  end
  local current=sc[m.set]
  current.Name="CurrentHarbour" current.Parent=d
  old=before:Clone() old.Name="Before"
  old:PivotTo(old:GetPivot()+V(x,0,0)) old.Parent=sc
  return "BEFORE"
 end
 worlds:SetAttribute("Selected",selected)
 light(d.Light,m)
 local o=V(x,0,0)
 if view=="CROWD" then
  local z=math.max(55,35+42/(ratio*.8))
  local y=10+(z-27)*.29
  frame(o+V(0,y,z),o+V(0,if ratio<.85 then y+1 else 25,0),77)
 elseif view=="WIDE" then
  frame(o+V(0,.37,1)*math.max(102,183/ratio),o+V(0,22,0),46)
 else
  local distance=math.max(36/ratio,41*1.87)
  local at=o+require(F.Plots)[4]+V(0,16+(if cam.ViewportSize.Y<510 then -distance*.063 else 0),0)
  frame(at+V(.24,.44,1)*distance,at,46)
 end
 return m.name.." · "..view
end
return {data=data,open=open}
