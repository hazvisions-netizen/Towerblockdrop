-- DA-132 yard check. Run in the Studio command bar (Edit mode, or Server during Play) before and after every shared
-- edit and before saving or publishing. Read-only. Returns "OK ..." or "MISSING ..." with the failing items.
local plots=require(game.ReplicatedStorage.FirstDrop.Plots)
local bad,info={},{}
local y=workspace:FindFirstChild("DropYard")
if not y then
 local b=game.ServerStorage:FindFirstChild("YardBackup")
 return "MISSING Workspace.DropYard"..(if b then " (backup present: run studio/RestoreYard.luau)" else " (no backup: run studio/RebuildYard.luau)")
end
local function count(m) local n=0 for _,d in m:GetDescendants() do if d:IsA("BasePart") then n+=1 end end return n end
local function need(name,got,min) info[#info+1]=name.." "..got if got<min then bad[#bad+1]=("%s %d (need %d)"):format(name,got,min) end end
-- DA-118: only the permanent yard counts here (other maps' sets come and go); a stored harbour still counts
local function permanent()
 local n=count(y)
 local sc=y:FindFirstChild("Scenery")
 if sc then for _,set in sc:GetChildren() do if set.Name~="Harbour" then n-=count(set) end end end
 if not (sc and sc:FindFirstChild("Harbour")) then
  local st=game.ServerStorage:FindFirstChild("SceneryStore")
  local h=st and st:FindFirstChild("Harbour")
  if h then n+=count(h) end
 end
 return n
end
need("yard parts",permanent(),1000)
local slab,pads,hooks,masts=0,0,0,0
for _,c in y:GetChildren() do
 if c:IsA("BasePart") then
  if math.abs(c.Size.X-164)<.1 and math.abs(c.Size.Z-82)<.1 then slab+=1 end
  for _,pl in plots do
   local r=c.Position-pl
   if math.abs(c.Size.X-21)<.05 and math.abs(c.Size.Z-21)<.05 and math.abs(r.X)<.1 and math.abs(r.Z)<.1 then pads+=1 end
   if math.abs(c.Size.X-2)<.05 and math.abs(c.Size.Y-.65)<.05 and math.abs(r.X)<.1 and math.abs(r.Z)<.1 then hooks+=1 end
   if math.abs(c.Size.Y-56)<.05 and math.abs(r.Z+11)<.1 and math.abs(r.X)<2 then masts+=1 end
  end
 end
end
need("slab",slab,1)
need("pads on plots",pads,6)
need("crane hooks",hooks,6)
need("crane masts",masts,12)
local function set(path,min)
 local m=y
 for seg in path:gmatch("[^.]+") do m=m and m:FindFirstChild(seg) end
 need(path,m and count(m) or 0,min)
end
set("Playground",70)
set("Playground.Props",8)
set("Refine",150)
-- DA-118: during Play the map switcher may have moved the harbour set to the store; it counts in either place
do
 local h=y:FindFirstChild("Scenery") and y.Scenery:FindFirstChild("Harbour")
 local st=game.ServerStorage:FindFirstChild("SceneryStore")
 h=h or (st and st:FindFirstChild("Harbour"))
 need("Harbour set",h and count(h) or 0,240)
end
set("Crowd",40)
local store=game.ServerStorage:FindFirstChild("SceneryStore")
local display=workspace:FindFirstChild("MapDisplay")
if display and game.RunService:IsRunning() then table.insert(bad,"MapDisplay still in Play") end
local maps=game.ReplicatedStorage.FirstDrop.Maps
local source=if game.RunService:IsRunning() then maps else maps:Clone()
for _,def in require(source) do
 local staged=display and display:FindFirstChild(def.set)
 local stored=store and store:FindFirstChild(def.set)
 local live=y:FindFirstChild("Scenery") and y.Scenery:FindFirstChild(def.set)
 local root=staged or stored or live
 if (staged and (stored or live)) or (stored and live) then table.insert(bad,def.set.." duplicate") end
 if root and def.home then
  local home,x=root:GetAttribute("MapHome"),root:GetAttribute("DisplayX")
  if not root:IsA("Model") or (staged and (typeof(home)~="CFrame" or typeof(x)~="number"
    or (home.Position-def.home).Magnitude>=.01 or not root:GetPivot():FuzzyEq(home+Vector3.new(x,0,0),.000001)))
    or (not staged and (root:GetPivot().Position-def.home).Magnitude>=.01) then
   table.insert(bad,def.set.." wrong pivot")
  end
 end
 if display and (not display:FindFirstChild("DisplaySigns") or not display.DisplaySigns:FindFirstChild(def.id)
  or (staged and (not display:FindFirstChild("DisplayYards") or not display.DisplayYards:FindFirstChild(def.set)))) then
  table.insert(bad,def.set.." display fixtures")
 end
 if def.parts and (root or def.enabled) then
  local n=if root then count(root) else 0
  local line=("%s %d/%d"):format(def.set,n,def.parts)
  table.insert(info,line)
  if n~=def.parts then table.insert(bad,line) end
 end
end
if source~=maps then source:Destroy() end
local unlocked=0
for _,d in y:GetDescendants() do
 local inOther=d:FindFirstAncestor("Scenery") and not d:FindFirstAncestor("Harbour")
 if d:IsA("BasePart") and not d.Locked and not inOther then unlocked+=1 end
end
if unlocked>0 then bad[#bad+1]=unlocked.." unlocked parts" end
local backup=game.ServerStorage:FindFirstChild("YardBackup")
info[#info+1]="backup "..(if backup then count(backup) else "none")
if #bad>0 then return "MISSING "..table.concat(bad,"; ").." | "..table.concat(info,", ") end
return "OK "..table.concat(info,", ")
