-- DA-118 map client. Follows the server's map (attributes on ReplicatedStorage.FirstDrop): on a real change it shows
-- a short NEXT MAP cover until the new set has arrived (at least about 1 s, at most 3 s), stops the old map's module,
-- goes back to one saved base light, applies the new map's day values and starts its module. Works for late joiners.
-- Map modules ({day,dusk,start(root)}, docs/maps/MAP_SWITCHER.md) are optional; the harbour has none.
local Players=game:GetService("Players")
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
local U,S=require(F:WaitForChild("UIKit")),require(F.Style)
local veil=U.new("CanvasGroup",gui,"Cover")
veil.BackgroundTransparency=0
veil.BackgroundColor3=S.black
local banner=U.plate(veil,"Show",S.hot,6)
banner.AnchorPoint=Vector2.one*.5
banner.Position=UDim2.fromScale(.5,.52)
banner.Size=UDim2.fromScale(.93,.36)
U.tape(banner.Face,false,6)
U.tape(banner.Face,true,6)
local label=U.text(veil,"Next","NEXT MAP",.5,.263,.5,.12,28,S.yellow)
local title=U.text(banner.Face,"Title","",.5,.46,.92,.83,60,S.white,true)
title.UIStroke.Thickness=4
local function fade(goal,t)
 return U.tween(veil,t,{GroupTransparency=goal})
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

local function close(name)
 if gui.Enabled and title.Text==name then return end
  title.Text=name or ""
  local size=workspace.CurrentCamera.ViewportSize
  title.TextSize=math.floor(math.min(size.Y*.27,size.X*.815*100/game.TextService:GetTextSize(title.Text,100,Enum.Font.Bangers,Vector2.new(3000,300)).X))
  label.TextSize=math.clamp(math.floor(size.Y*.069),23,68)
 label.Visible=true
 veil.GroupTransparency=0
 gui.Enabled=true
 U.pop(banner,1.18)
end
local function preview()
 local name=F:GetAttribute("MapPreview")
 if not name then return end
 local seq=F:GetAttribute("MapSeq")
 close(name)
 task.delay(2.65,function()
  if current(seq) and title.Text==name then gui.Enabled=false end
 end)
end
F:GetAttributeChangedSignal("MapPreview"):Connect(preview)
preview()
local function startMap(cover)
 local seq=F:GetAttribute("MapSeq")
 if seq==nil or seq==shownSeq then return end
 shownSeq=seq
 local set,name,module=F:GetAttribute("MapSet"),F:GetAttribute("MapName"),F:GetAttribute("MapClient")
 local ready=false
 if cover then
  close(name)
  local began=os.clock()
  task.spawn(function()
   task.wait(1)
   while not ready and current(seq) and os.clock()-began<2.65 do task.wait() end
   if not current(seq) then return end
   label.Visible=false
   fade(1,.3).Completed:Wait()
   if current(seq) then gui.Enabled=false end
  end)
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
 game.RunService.PreRender:Wait()
 game.RunService.PreRender:Wait()
 ready=true
end
-- Map modules can follow the round through update(state)
F:WaitForChild("Signal").OnClientEvent:Connect(function(s)
 if running and running.update and type(s)=="table" and s.phase then pcall(running.update,s) end
end)
F:GetAttributeChangedSignal("MapSeq"):Connect(function() task.spawn(startMap,true) end)
-- Joining: let the game set its daylight first, then apply the current map without a cover
task.delay(1,function() startMap(false) end)
