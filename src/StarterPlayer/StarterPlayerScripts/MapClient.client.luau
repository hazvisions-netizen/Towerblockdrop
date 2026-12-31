-- DA-118 map client. Follows the server's map (attributes on ReplicatedStorage.FirstDrop): on a real change it shows
-- a short NEXT MAP cover until the new set has arrived (at least about 1 s, at most 3 s), stops the old map's module,
-- goes back to one saved base light, applies the new map's day values and starts its module. Works for late joiners.
-- Map modules ({day,dusk,start(root)}, docs/maps/MAP_SWITCHER.md) are optional; the harbour has none.
local Players=game:GetService("Players")
local TweenService=game:GetService("TweenService")
local L=game:GetService("Lighting")
local player=Players.LocalPlayer
local F=game:GetService("ReplicatedStorage"):WaitForChild("FirstDrop")
local PROPS={"ClockTime","Brightness","ExposureCompensation","Ambient","OutdoorAmbient","ColorShift_Top","ColorShift_Bottom","FogColor","FogStart","FogEnd","GeographicLatitude","EnvironmentDiffuseScale","EnvironmentSpecularScale","ShadowSoftness"}
local base
local function saveBase()
 if base then return end
 base={}
 for _,k in PROPS do base[k]=L[k] end
end
local function apply(values) for k,v in values do pcall(function() L[k]=v end) end end

-- Cover
local gui=Instance.new("ScreenGui")
gui.Name="MapCover"
gui.IgnoreGuiInset=true
gui.ScreenInsets=Enum.ScreenInsets.None
gui.DisplayOrder=50
gui.ResetOnSpawn=false
gui.Enabled=false
gui.Parent=player:WaitForChild("PlayerGui")
local veil=Instance.new("Frame")
veil.Size=UDim2.fromScale(1,1)
veil.BackgroundColor3=Color3.fromHex("20344B")
veil.BorderSizePixel=0
veil.Parent=gui
local function text(t,size,y,color)
 local l=Instance.new("TextLabel")
 l.BackgroundTransparency=1
 l.AnchorPoint=Vector2.new(.5,.5)
 l.Position=UDim2.fromScale(.5,y)
 l.Size=UDim2.new(.9,0,0,size)
 l.Font=Enum.Font.FredokaOne
 l.TextScaled=true
 l.TextColor3=color
 l.Text=t
 l.Parent=veil
 return l
end
text("NEXT MAP",40,.42,Color3.fromHex("FFC83D"))
local title=text("",64,.52,Color3.fromHex("F5F0E6"))
local function fade(goal,t)
 local tw=TweenService:Create(veil,TweenInfo.new(t),{BackgroundTransparency=goal})
 for _,l in veil:GetChildren() do if l:IsA("TextLabel") then TweenService:Create(l,TweenInfo.new(t),{TextTransparency=goal}):Play() end end
 tw:Play()
 return tw
end

-- Wait until the set has arrived: present and its part count steady for 0.3 s, at most `limit` seconds
local function arrived(set,limit)
 local t0,last,steady=os.clock(),-1,0
 while os.clock()-t0<limit do
  local y=workspace:FindFirstChild("DropYard")
  local root=y and y:FindFirstChild("Scenery") and y.Scenery:FindFirstChild(set)
  if root then
   local n=0 for _,d in root:GetDescendants() do if d:IsA("BasePart") then n+=1 end end
   if n>0 and n==last then steady+=.1 if steady>=.3 then return root end else steady=0 end
   last=n
  end
  task.wait(.1)
 end
 local y=workspace:FindFirstChild("DropYard")
 return y and y:FindFirstChild("Scenery") and y.Scenery:FindFirstChild(set)
end

local running,shownSeq
local function startMap(cover)
 local seq=F:GetAttribute("MapSeq")
 if seq==nil or seq==shownSeq then return end
 shownSeq=seq
 local set,name,module=F:GetAttribute("MapSet"),F:GetAttribute("MapName"),F:GetAttribute("MapClient")
 if cover then
  title.Text=name or ""
  veil.BackgroundTransparency=1
  gui.Enabled=true
  fade(0,.25).Completed:Wait()
 end
 local t0=os.clock()
 if running then pcall(running.stop) running=nil end
 saveBase()
 apply(base)
 local root=arrived(set,if cover then 2.75 else 3)
 local def
 if module and module~="" then
  local m=F:FindFirstChild(module)
  if m and m:IsA("ModuleScript") then
   local ok,v=pcall(require,m)
   if ok then def=v else warn("MapClient: "..module.." failed: "..tostring(v)) end
  end
 end
 if def and def.day then apply(def.day) end
 -- DropLight (Ben) takes the drop light per map when it supports it; nil puts back the normal values
 local okLight,light=pcall(require,F:WaitForChild("DropLight",2))
 if okLight and type(light)=="table" and light.setDusk then pcall(light.setDusk,def and def.dusk or nil) end
 if def and def.start and root then
  local ok,obj=pcall(def.start,root)
  if ok and type(obj)=="table" then running=obj else if not ok then warn("MapClient: start failed: "..tostring(obj)) end end
 end
 if cover then
  local wait=1-(os.clock()-t0)
  if wait>0 then task.wait(wait) end
  fade(1,.3).Completed:Wait()
  gui.Enabled=false
 end
end
-- Map modules can follow the round through update(state)
F:WaitForChild("Signal").OnClientEvent:Connect(function(s)
 if running and running.update and type(s)=="table" and s.phase then pcall(running.update,s) end
end)
F:GetAttributeChangedSignal("MapSeq"):Connect(function() task.spawn(startMap,true) end)
-- Joining: let the game set its daylight first, then apply the current map without a cover
task.delay(1,function() startMap(false) end)
