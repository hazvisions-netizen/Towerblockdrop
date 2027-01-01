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

local expected={}
for _,m in require(F:WaitForChild("Maps")) do expected[m.set]=m.parts end
local light=require(F:WaitForChild("DropLight"))
local running,shownSeq
local function current(seq) return F:GetAttribute("MapSeq")==seq end
local function arrived(set,seq)
 local warnAt=os.clock()+20
 while current(seq) do
  local y=workspace:FindFirstChild("DropYard")
  local root=y and y:FindFirstChild("Scenery") and y.Scenery:FindFirstChild(set)
  local n=0
  if root then
   for _,d in root:GetDescendants() do if d:IsA("BasePart") then n+=1 end end
   if n>=(expected[set] or 1) then return root end
  end
  if os.clock()>=warnAt then
   warn(("MapClient: %s incomplete after 20 seconds (%d/%d parts). Still waiting."):format(set,n,expected[set] or 1))
   warnAt=math.huge
  end
  task.wait(.12)
 end
end

local function startMap(cover)
 local seq=F:GetAttribute("MapSeq")
 if seq==nil or seq==shownSeq then return end
 shownSeq=seq
 local set,name,module=F:GetAttribute("MapSet"),F:GetAttribute("MapName"),F:GetAttribute("MapClient")
 local ready=false
 if cover then
  title.Text=name or ""
  veil.BackgroundTransparency=1
  gui.Enabled=true
  local began=os.clock()
  task.spawn(function()
   task.wait(1)
   while not ready and current(seq) and os.clock()-began<2.65 do task.wait() end
   if not current(seq) then return end
   fade(1,.3).Completed:Wait()
   if current(seq) then gui.Enabled=false end
  end)
  fade(0,.25).Completed:Wait()
  if not current(seq) then return end
 end
 if running then pcall(running.stop) running=nil end
 saveBase()
 apply(base)
 light.setDusk(nil)
 local root=arrived(set,seq)
 if not root then return end
 if module and module~="" then
  local sky=L:FindFirstChildOfClass("Sky")
  local backup=sky and sky:Clone()
  local air=L:FindFirstChildOfClass("Atmosphere")
  local clouds=workspace.Terrain:FindFirstChildOfClass("Clouds")
  local ok,obj=pcall(function()
   local def=require(F:WaitForChild(module,5))
   if not current(seq) then return end
   if def.day then apply(def.day) end
   light.setDusk(def.dusk)
   return def.start(root)
  end)
  if not current(seq) then
   if ok and obj then pcall(obj.stop) end
   if backup then backup:Destroy() end
   return
  end
  if ok and type(obj)=="table" then
   running=obj
   if backup then backup:Destroy() end
  else
   local active=L:FindFirstChildOfClass("Sky")
   if active then active:Destroy() end
   if backup then backup.Parent=L end
   if air then air.Parent=L end
   if clouds then clouds.Parent=workspace.Terrain end
   apply(base)
   light.setDusk(nil)
   warn("MapClient: start failed: "..tostring(obj))
  end
 end
 ready=true
end
-- Map modules can follow the round through update(state)
F:WaitForChild("Signal").OnClientEvent:Connect(function(s)
 if running and running.update and type(s)=="table" and s.phase then pcall(running.update,s) end
end)
F:GetAttributeChangedSignal("MapSeq"):Connect(function() task.spawn(startMap,true) end)
-- Joining: let the game set its daylight first, then apply the current map without a cover
task.delay(1,function() startMap(false) end)
