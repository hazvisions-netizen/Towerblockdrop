-- Studio-only developer testing mode (DA-033). Live servers keep the inert defaults below.
-- Use from the server: game.ServerStorage.DropDev:Invoke(command, ...). Clients cannot reach ServerStorage.
local Tower=require(game.ReplicatedStorage.FirstDrop.Tower)
local Dev={scale=1,object=nil,savings=setmetatable({},{__mode="k"})}
function Dev.init(r)
 if not game:GetService("RunService"):IsStudio() then return end
 local bots,cmds=0,{}
 -- Bots are plain tables in the queue, so they take plots, build, auto-ready and score like players.
 function cmds.bot(stack,rulesId,shield) -- rulesId (optional) builds under that mode's limits, e.g. "highrise" for 12 floors; shield (optional) = Shield Floor index (DA-121, bots spend nothing)
  bots+=1
  local rules=rulesId and require(game.ReplicatedStorage.FirstDrop.RoundRules).get(rulesId) or nil
  local s={} for _,k in stack or {"Wood"} do Tower.edit(s,k,rules) end
  local b={UserId=-1000-bots,Name="Bot"..bots,shield=shield,stack=s}
  table.insert(r.queue,b)
  return b.UserId,s
 end
 function cmds.clearbots()
  for i=#r.queue,1,-1 do if type(r.queue[i])=="table" then table.remove(r.queue,i) end end
  if r.wins then for id in r.wins do if id<0 then r.wins[id]=nil end end end -- bot ids are reused after clearbots
  bots=0
  return true
 end
 function cmds.savings(n,userId) -- one-shot override for the next BUILDING, never change a live budget
  local P=game.Players
  local p=if userId then P:GetPlayerByUserId(userId) else P:GetPlayers()[1]
  if not p or r.savings[p]==nil then return "no player" end
  if type(n)~="number" or n%1~=0 then return "integer required" end
  Dev.savings[p]=math.clamp(n,0,require(game.ReplicatedStorage.FirstDrop.RoundRules).savingsCap)
  return Dev.savings[p]
 end
 function cmds.object(n) Dev.object=n return n end -- payload index into Objects, nil = random
 function cmds.speed(k) Dev.scale=1/math.max(k or 1,.01) return Dev.scale end -- applies from the next phase
 function cmds.rules(id) -- DA-039: force the next round's mode, nil = rotation
  if id~=nil and not require(game.ReplicatedStorage.FirstDrop.RoundRules).get(id) then return "modes: standard, tight, highrise" end
  Dev.nextRules=id
  return id or "rotation"
 end
 function cmds.skip() r.state.deadline=0 return r.state.phase end
 -- DA-118: force the next map change (after the current round), also for maps that are not enabled
 function cmds.map(id)
  local S=require(script.Parent.MapSwitcher)
  return S.force(id),S.current()
 end
 -- DA-118: swap right now (testing only; normal play changes maps between rounds)
 function cmds.mapnow(id)
  local S=require(script.Parent.MapSwitcher)
  return S.show(id),S.current()
 end
 -- DA-118: a throwaway test map that exists only in this Play session (never saved): big blocks and its own sky
 function cmds.testmap()
  local S=require(script.Parent.MapSwitcher)
  local st=game.ServerStorage:FindFirstChild("SceneryStore")
  if not st:FindFirstChild("TestBlocks") then
   local m=Instance.new("Model") m.Name="TestBlocks"
   local part=require(game.ReplicatedStorage.FirstDrop.Parts)
   for i=-3,3 do part(m,Vector3.new(i*40,15,-120),Vector3.new(24,30,24),({"E45C42","48E6CE","FFC83D","3867B5"})[i%4+1]) end
   part(m,Vector3.new(0,1,0),Vector3.new(600,2,600),"7BC65A","Grass").CanCollide=false
   m.Parent=st
  end
  S.register({id="Test",name="Test Blocks",set="TestBlocks",sea=false,enabled=true,client="TestMapClient"})
  return true
 end
 -- DA-125: queue a chaos moment as if the first player bought it, e.g. chaos("Meteor") or chaos("Choose",3)
 function cmds.chaos(kind,object)
  local p=game:GetService("Players"):GetPlayers()[1]
  if not p then return "no player" end
  local C=require(script.Parent.Chaos)
  if object then C.pick(p,object) end
  return C.grant(p,kind or "Meteor","dev_"..game:GetService("HttpService"):GenerateGUID(false)),#C.view()
 end
 -- DA-122: give a test player boost stock without a purchase, e.g. boost("Shield",3); Studio only like all DevMode
 function cmds.boost(kind,amount,userId)
  local P=game:GetService("Players")
  local p=if userId then P:GetPlayerByUserId(userId) else P:GetPlayers()[1]
  if not p then return "no player" end
  local B=require(script.Parent.Boosts)
  return B.grant(p,kind or "Shield",amount or 1,"dev_"..game:GetService("HttpService"):GenerateGUID(false)),B.count(p,kind or "Shield")
 end
 function cmds.state() return r.state end
 local f=Instance.new("BindableFunction")
 f.Name="DropDev"
 f.OnInvoke=function(cmd,...)
  local c=cmds[cmd]
  if not c then return "commands: bot, clearbots, object, speed, rules, skip, state, savings, boost, chaos, map, testmap" end
  return c(...)
 end
 f.Parent=game:GetService("ServerStorage")
end
return Dev
