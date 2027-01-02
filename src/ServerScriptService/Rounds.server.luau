local maps=require(script.Parent.MapSwitcher) -- Isolate the edit display before any other startup work.
local F=game.ReplicatedStorage.FirstDrop
local remote=F.Signal
local P=game.Players
local Tower=require(F.Tower)
local RoundRules=require(F.RoundRules)
local objects=require(F.Objects)
local resolve=require(script.Parent.Damage)
local oneMove=require(script.Parent.OneMove) -- DA-095
local onboard=require(script.Parent.Onboarding) -- DA-106
local tips={} -- DA-095: last One Move Away tip per player, sent only in that player's private state
local score=require(script.Parent.Scoring)
local queue,savings,last,rows={},{},{},{}
local wins={} -- DA-077: session wins by id for this server (bots included); copied onto rows as row.wins
local state={phase="WAITING",round=0,rows=rows,deadline=0}
local function now() return workspace:GetServerTimeNow() end
local function sync() remote:FireAllClients(state) end
-- DA-041: a player's own progression snapshot travels only in private copies of state, as state.profile.
local prog=require(script.Parent.Progression)
local challenges=require(script.Parent.Challenges)
local spin=require(script.Parent.Spin)
local party=require(script.Parent.Party)
-- DA-073: replies to menu requests use their own remote so Signal only ever carries round state
local menuReply=F:FindFirstChild("MenuReply") or Instance.new("RemoteEvent")
menuReply.Name="MenuReply"
menuReply.Parent=F
-- DA-041/DA-053: own profile and daily challenges travel only in private copies of state.
local boosts=require(script.Parent.Boosts) -- DA-122
local rewards=require(script.Parent.Rewards) -- DA-152
local chaos=require(script.Parent.Chaos) -- DA-125
maps.init()
local current -- DA-125: this round's chaos entry, given back if the round fails
local spent={} -- DA-122: boosts spent this round, refunded if the round fails
local function private(p) local t=table.clone(state) t.profile=prog.snapshot(p) t.challenges=challenges.snapshot(p) t.oneMove=tips[p] t.tutorialDone=onboard.done(p) t.boosts=boosts.snapshot(p) t.rewards=rewards.snapshot(p) remote:FireClient(p,t) end
local dev=require(script.Parent.DevMode)
local funnel=require(script.Parent.Funnel)
local dirty=false
local syncAt={}
dev.init({queue=queue,savings=savings,state=state,wins=wins})
local seats={}
-- DA-127: everyone stands on the crowd platform (studio/BuildCrowdPlatform, deck top y 5) facing the towers.
-- Players may run and jump on it; anyone outside these bounds is put back on their spot.
local CROWD={x0=-37,x1=37,z0=24,z1=34,y0=2,y1=30}
local function spot(n)
 local col,row=(n-1)%9,(n-1)//9
 local at=Vector3.new((col-4)*7,8,27+(row%2)*4)
 return CFrame.lookAt(at,at+Vector3.new(0,0,-1))
end
local function join(p)
 if savings[p]~=nil then return end
 savings[p]=0
 local n=table.find(seats,false) or #seats+1
 seats[n]=p
 local function seat(character)
  if character:WaitForChild("HumanoidRootPart",8) and character.Parent then
   character:PivotTo(spot(n))
   -- DA-127 replaces DA-076's frozen characters: walking and jumping on the platform (footsteps stay muted by the empty RbxCharacterSounds)
   local hum=character:FindFirstChildOfClass("Humanoid")
   if hum then hum.WalkSpeed=14 hum.UseJumpPower=true hum.JumpPower=40 end
  end
 end
 p.CharacterAdded:Connect(seat)
 if p.Character then task.spawn(seat,p.Character) end
 -- DA-073: players join the queue from the main menu's PLAY button (Signal key "Play"), not on connect
 task.spawn(function() -- DA-075: invited players follow their party; party servers expose their code
  party.fromLaunchData(p)
  if party.code() then state.party={code=party.code()} sync() end
 end)
 p:SetAttribute("DropWins",0)
 task.spawn(function()
  task.spawn(challenges.load,p)
  task.spawn(function() onboard.load(p) if p.Parent==P then private(p) end end) -- DA-106
  -- DA-122/152: rewards load after boosts, so a reward Shield never races the boost stock read
  task.spawn(function() boosts.load(p) if p.Parent==P then private(p) end rewards.load(p) if p.Parent==P then private(p) end end)
  local s,err=prog.load(p)
  if s then funnel.level(p,s.level) end
  if s then if p.Parent==P then private(p) end else warn("Progression load failed: "..tostring(err)) end
 end)
end
P.PlayerAdded:Connect(join)
-- DA-127: return anyone who leaves the crowd platform bounds (falls, glitches or gets flung) within about a second
task.spawn(function()
 while true do
  task.wait(.5)
  for n,p in seats do
   local root=p and p.Character and p.Character:FindFirstChild("HumanoidRootPart")
   if root then
    local at=root.Position
    if at.X<CROWD.x0 or at.X>CROWD.x1 or at.Z<CROWD.z0 or at.Z>CROWD.z1 or at.Y<CROWD.y0 or at.Y>CROWD.y1 then
     p.Character:PivotTo(spot(n))
     root.AssemblyLinearVelocity=Vector3.zero
    end
   end
  end
 end
end)
for _,p in P:GetPlayers() do join(p) end
P.PlayerRemoving:Connect(function(p)
 local at=table.find(queue,p)
 if at then table.remove(queue,at) end
 local s=table.find(seats,p)
 if s then seats[s]=false end
 for i,row in rows do if row.id==p.UserId then table.remove(rows,i) break end end
 savings[p],last[p],syncAt[p],wins[p.UserId],tips[p]=nil,nil,nil,nil,nil
 onboard.leave(p)
 boosts.leave(p)
 chaos.leave(p)
 sync()
end)
remote.OnServerEvent:Connect(function(p,key,round)
 if type(key)~="string" or #key>16 or savings[p]==nil then return end
 local t=now()
 if t-(last[p] or 0)<.045 then return end
 last[p]=t
 if key=="Sync" then -- DA-059: full-state replies at most every 0.5 s per player
  if t-(syncAt[p] or 0)<.5 then return end
  syncAt[p]=t
  private(p)
  return
 end
 if key=="Spin" then -- DA-074: free daily spin, XP only, server decides, one claim per UTC day
  task.spawn(function()
   local r=spin.spin(prog,p)
   menuReply:FireClient(p,{spin=r or false})
   if p.Parent==P then private(p) end
  end)
  return
 end
 if key=="Party:create" then -- DA-075: reserve a party server and reply with its code
  task.spawn(function() local ok,msg,code=party.create(p) menuReply:FireClient(p,{party={ok=ok,msg=msg,code=code}}) end)
  return
 end
 if key:sub(1,3)=="PJ:" then -- DA-075: join a party by 6-character code
  task.spawn(function() local ok,msg=party.join(p,key:sub(4)) menuReply:FireClient(p,{party={ok=ok,msg=msg}}) end)
  return
 end
 local pickAt=key:match("^Chaos:pick:(%d)$") -- DA-125: the object a buyer wants before paying for Choose
 if pickAt then chaos.pick(p,tonumber(pickAt)) return end
 if key=="Tut:done" then -- DA-106: tutorial finished or skipped; idempotent
  onboard.finish(p)
  private(p)
  return
 end
 if key=="Play" then -- DA-073: main menu PLAY; idempotent, joins the next round
  if not table.find(queue,p) then table.insert(queue,p) end
  return
 end
 if key:sub(1,6)=="Claim:" then -- DA-053: claim a finished daily challenge, any phase
  local id=key:sub(7)
  task.spawn(function()
   local snap=challenges.snapshot(p)
   for _,o in (snap and snap.list or {}) do
    -- bonus is idempotent per day and id, so a retry after a failed claim never grants twice
    if o.id==id and o.done and not o.claimed and prog.bonus(p,snap.day,id,o.rewardXP) then challenges.claim(p,id) end
   end
   if p.Parent==P then private(p) end
  end)
  return
 end
 if state.phase~="BUILDING" or t>=state.deadline or round~=state.round then return end
 for _,row in rows do
  if row.id==p.UserId and not row.ready then
   local shieldAt=key:match("^Shield:(%d+)$") -- DA-121: mark one floor as the Shield Floor (0 clears)
   if shieldAt then
    local i=tonumber(shieldAt)
    if i==0 then row.shield=nil
    elseif i<=#row.stack and boosts.count(p,"Shield")>0 then row.shield=i
    else return end
   elseif key=="Ready" and #row.stack>0 then row.ready=true funnel.step(p,3)
   elseif not Tower.edit(row.stack,key,row) then return
   else funnel.step(p,2) end
   if row.shield and row.shield>#row.stack then row.shield=nil end -- the shielded floor was removed
   row.nextSaved=Tower.rollover(row)
   row.acted=true -- DA-041: only rounds the player took part in earn progression
   dirty=true -- flushed by the phase loop, at most one broadcast per tick
   return
  end
 end
end)
local function phase(name,duration)
 duration*=dev.scale
 state.phase=name
 state.start=now()
 state.deadline=state.start+duration
 sync()
 while now()<state.deadline and (#rows>0 or name=="RESET") do
  if name=="BUILDING" then
   local all=true
   for _,row in rows do if not row.ready then all=false break end end
   if all then break end
  end
  if dirty then dirty=false sync() end
  task.wait(.05)
 end
end
local function round()
 table.clear(spent)
 state.phase="WAITING"
 while #queue==0 do task.wait(.2) end
 state.round+=1
 local began=now() -- DA-152: playtime counts from here to the results
 -- DA-125: announce any chaos moment before building starts, for everyone
 current=chaos.take(state.round)
 state.chaos=if current then {kind=current.kind,by=current.by,object=current.object} else nil
 state.chaosQueue=#chaos.view()
 local rules=RoundRules.get(dev.nextRules) or RoundRules.pick(state.round)
 dev.nextRules=nil
 state.rules={id=rules.id,name=rules.name,budget=rules.budget,limit=rules.limit}
 for i=1,math.min(#queue,6) do
  local p=queue[i]
  local bot=type(p)=="table"
  local saved=dev.savings[p] or savings[p] or 0
  if not bot then savings[p]=saved dev.savings[p]=nil end
  table.insert(rows,{id=p.UserId,name=p.Name,plot=({3,4,2,5,1,6})[i],wins=wins[p.UserId] or 0,
   stack=if bot then table.clone(p.stack) else {},ready=bot,shield=if bot then p.shield else nil,
   budget=rules.budget+saved,limit=rules.limit,saved=saved,nextSaved=saved})
 end
 funnel.start(rows)
 phase("BUILDING",15)
 -- Stage against the Player instance. A disconnect/rejoin or a failed round cannot cash this in.
 local pending={}
 for _,row in rows do
  local p=P:GetPlayerByUserId(row.id)
  if p then pending[p]=row.nextSaved end
 end
 state.object=dev.object or (current and current.object) or math.random(#objects)
 phase("OBJECT_REVEAL",3)
 phase("COUNTDOWN",3)
 -- DA-121/122: a Shield Floor is spent as the drop starts; if the spend fails the shield is dropped
 for _,row in rows do
  local p=P:GetPlayerByUserId(row.id)
  if row.shield and p then
   if boosts.spend(p,"Shield") then spent[p]="Shield" task.spawn(private,p) else row.shield=nil end
  end
 end
 local hits=chaos.object(objects[state.object],current) -- DA-125: Meteor Drop hits harder, for every tower
 for _,row in rows do row.hit=resolve(row.stack,hits,row.shield) end
 state.drop=now()
 phase("DROP",5)
 phase("RESOLUTION",1)
 state.winners=score(rows)
 state.confirmed=true -- DA-077: rank and hit.alive are final from here until RESET
 for _,row in rows do
  local p=P:GetPlayerByUserId(row.id)
  if row.rank==1 and row.hit.alive>0 then
   wins[row.id]=(wins[row.id] or 0)+1
   if p then p:SetAttribute("DropWins",p:GetAttribute("DropWins")+1) end
  end
  row.wins=wins[row.id] or 0
  -- DA-095: after a loss, one single-floor change that would have kept more floors against this payload and rules
  if p then
   local lost=row.rank>1 or row.hit.alive==0
   local tip=lost and #row.stack>0 and oneMove(row.stack,chaos.object(objects[state.object],current),row) or nil
   tips[p]=tip and {round=state.round,object=tip.object,was=tip.was,alive=tip.alive,floor=tip.floor,from=tip.from,to=tip.to,add=tip.add} or nil
   private(p)
  end
 end
 -- DA-041: one authoritative award per real participant (bots have no Player), saved off the round loop.
 local r=state.round
 for _,row in rows do
  local p=P:GetPlayerByUserId(row.id)
  if p and row.acted and #row.stack>0 then -- no XP farming from idle rounds or empty towers
   local alive,won=row.hit.alive,row.rank==1 and row.hit.alive>0
   task.spawn(function()
    local s,err=prog.award(p,r,alive,won)
    if s then funnel.level(p,s.level) if p.Parent==P then private(p) end else warn("Progression award failed: "..tostring(err)) end
   end)
   funnel.result(p,state.rules and state.rules.id or "standard",objects[state.object].name,alive,won) -- DA-063
   -- DA-053: daily challenge progress from the same authoritative result
   local result={round=r,surviving=alive,won=won,stack=table.clone(row.stack),rulesId=state.rules and state.rules.id or "standard"}
   task.spawn(function() if challenges.record(p,result) and p.Parent==P then private(p) end end)
   task.spawn(function() if boosts.daily(p) and p.Parent==P then private(p) end end) -- DA-122: one free Shield per day from playing
  end
 end
 for _,row in rows do funnel.step(P:GetPlayerByUserId(row.id),4) end
 -- DA-152: playtime and the day's reward for everyone who pressed PLAY: builders who acted and watchers on the platform; idle builders get nothing
 -- shortcut: an idle watcher still counts, the server cannot tell; add an input heartbeat if farming shows up
 local idle={}
 for _,row in rows do if not (row.acted and #row.stack>0) then idle[row.id]=true end end
 local secs=now()-began
 for _,p in queue do
  if typeof(p)=="Instance" and not idle[p.UserId] then
   task.spawn(function() if rewards.roundDone(p,r,secs) and p.Parent==P then private(p) end end)
  end
 end
 phase("RESULTS",4)
 if #queue>6 then for i=1,6 do table.insert(queue,table.remove(queue,1)) end end
 table.clear(rows)
 state.drop,state.object,state.winners,state.confirmed=nil,nil,nil,nil
 state.chaos,current=nil,nil
 phase("RESET",1)
 maps.preview()
 task.wait(.4)
 -- DA-118: every fourth finished round the map changes here, between rounds; the next BUILDING waits for the cover
 if maps.roundDone() then task.wait(1.2) end
 for p,value in pending do
  if savings[p]~=nil then savings[p]=value end
 end
end
-- DA-059: one failing round must not stop the server's round loop.
while true do
 local ok,err=pcall(round)
 if not ok then
  warn("Round failed: "..tostring(err))
  for p,kind in spent do if p.Parent==P then task.spawn(boosts.refund,p,kind) end end -- DA-122: failed round returns boosts
  table.clear(spent)
  chaos.giveBack(current) -- DA-125: a failed round re-runs its chaos moment
  state.chaos,current=nil,nil
  table.clear(rows)
  state.drop,state.object,state.winners,state.confirmed=nil,nil,nil,nil
  task.wait(1)
 end
end
