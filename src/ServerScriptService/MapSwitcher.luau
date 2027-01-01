-- DA-150. Detach the entire edit display before the first require or yield.
local display=workspace:FindFirstChild("MapDisplay")
if display then display.Parent=nil end
-- DA-118 map switcher (server). Swaps whole scenery sets by MOVING them between Workspace.DropYard.Scenery and
-- ServerStorage.SceneryStore: nothing is copied or destroyed, so no original can be lost. On maps without sea the
-- Harbor water part and the Baseplate are stored too. The current map is published as attributes on
-- ReplicatedStorage.FirstDrop (Map, MapName, MapSet, MapClient, MapSeq) so late joiners get it.
-- If anything is missing or fails, the old map stays and the rounds continue.
local SS=game:GetService("ServerStorage")
local F=game.ReplicatedStorage.FirstDrop
require(script.Parent.GameLighting).restore()
local list=require(F.Maps)
local M={every=4}
local byId={}
for _,m in list do byId[m.id]=m end
local current,forced,seq
local function yard() return workspace:FindFirstChild("DropYard") end
local function store()
 local s=SS:FindFirstChild("SceneryStore")
 if not s then s=Instance.new("Folder") s.Name="SceneryStore" s.Parent=SS end
 return s
end
local function scenery()
 local y=yard()
 return y and y:FindFirstChild("Scenery")
end
-- Validate outside Workspace. A failed set never reaches show(), even through a forced pick.
local function restore(m)
 local staged=display and display:FindFirstChild(m.set)
 local stored=store():FindFirstChild(m.set)
 assert(not (staged and stored),"duplicate set")
 local root=staged or stored or (scenery() and scenery():FindFirstChild(m.set))
 assert(root and root:IsA("Model"),"missing model")
 if staged then
  local home,x=root:GetAttribute("MapHome"),root:GetAttribute("DisplayX")
  assert(typeof(home)=="CFrame" and typeof(x)=="number","missing home or offset")
  local expected=home+Vector3.new(x,0,0)
  assert(root:GetPivot():FuzzyEq(expected,.000001) and (root:GetPivot().Position-expected.Position).Magnitude<.01,"display pivot moved")
  root:PivotTo(home)
 end
 assert((root:GetPivot().Position-m.home).Magnitude<.01,"wrong home position")
 local n=0
 for _,p in root:GetDescendants() do if p:IsA("BasePart") then n+=1 end end
 assert(n==m.parts,("expected %d parts, got %d"):format(m.parts,n))
 if staged then
  root:SetAttribute("DisplayX",nil)
  root.Parent=store()
 end
end
for _,m in list do
 if m.home then
  local ok,err=pcall(restore,m)
  if not ok then
   byId[m.id]=nil
   warn("MapSwitcher: skipping "..m.set.." - "..tostring(err))
  end
 end
end
if display then display:Destroy() display=nil end
local function find(set) local sc=scenery() return (sc and sc:FindFirstChild(set)) or store():FindFirstChild(set) end
local function publish(m)
 seq=(seq or 0)+1
 F:SetAttribute("Map",m.id)
 F:SetAttribute("MapName",m.name)
 F:SetAttribute("MapSet",m.set)
 F:SetAttribute("MapClient",m.client or "")
 F:SetAttribute("MapSeq",seq)
end
-- The water part and the Baseplate: shown on sea maps, stored otherwise. Looked up wherever they are now.
local function sea(on)
 local y,st=yard(),store()
 local water=(y and y:FindFirstChild("Harbor")) or st:FindFirstChild("Harbor")
 local base=workspace:FindFirstChild("Baseplate") or st:FindFirstChild("Baseplate")
 if water then water.Parent=if on then y else st end
 if base then base.Parent=if on then workspace else st end
end
function M.register(m) if not byId[m.id] then table.insert(list,m) end byId[m.id]=m end -- DevMode test maps
function M.current() return current end
function M.force(id) if byId[id] then forced=id return true end return false end
-- One place that chooses: a forced or voted map (DA-120 can call force), else random, never the map just played
function M.pick()
 if forced then local id=forced forced=nil return id end
 local pool={}
 for _,m in list do if byId[m.id] and m.enabled and m.id~=current and find(m.set) then table.insert(pool,m.id) end end
 if #pool==0 then return nil end
 return pool[math.random(#pool)]
end
-- Show map `id`. Returns true when the map changed.
function M.show(id)
 local m=byId[id]
 if not m or id==current then return false end
 local sc=scenery()
 local new=find(m.set)
 if not sc or not new then warn("MapSwitcher: "..tostring(id).." set "..tostring(m and m.set).." is missing, keeping "..tostring(current)) return false end
 local old=current and byId[current]
 local ok,err=pcall(function()
  new.Parent=sc
  for _,other in list do
   if other.id~=id then local s=sc:FindFirstChild(other.set) if s then s.Parent=store() end end
  end
  sea(m.sea)
 end)
 if not ok then
  warn("MapSwitcher: switching to "..id.." failed ("..tostring(err).."), keeping "..tostring(current))
  pcall(function()
   if old then local s=find(old.set) if s then s.Parent=sc end sea(old.sea) end
   if new.Parent==sc and (not old or old.set~=m.set) then new.Parent=store() end
  end)
  return false
 end
 current=id
 publish(m)
 return true
end
-- Start-up: keep whichever enabled map is already shown (the harbour in the saved place); otherwise the first enabled
function M.init()
 local sc=scenery()
 for _,m in list do
  if byId[m.id] and m.enabled and sc and sc:FindFirstChild(m.set) then
   current=m.id
   for _,other in list do if other.id~=m.id then local s=sc:FindFirstChild(other.set) if s then s.Parent=store() end end end
   sea(m.sea)
   publish(m)
   return current
  end
 end
 for _,m in list do if m.enabled and M.show(m.id) then return current end end
 return current
end
-- Called by Rounds after each finished round: every `every` rounds, change map. Never errors.
local finished=0
-- Reuse the RESET gap. No client acknowledgement or extra round delay.
local preview
function M.preview()
 if (finished+1)%M.every~=0 and not forced then return end
 preview=M.pick()
 if preview and preview~=current then F:SetAttribute("MapPreview",byId[preview].name) end
end
function M.roundDone()
 finished+=1
 if finished%M.every~=0 and not forced and not preview then return false end
 local ok,changed=pcall(function()
  local id=preview or M.pick()
  preview=nil
  return id~=nil and M.show(id)
 end)
 F:SetAttribute("MapPreview",nil)
 if not ok then warn("MapSwitcher: "..tostring(changed)) return false end
 return changed==true
end
return M
