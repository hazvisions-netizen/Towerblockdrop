-- Client presentation. All timing follows server snapshots and Effects' contact clock.
local FX=require(script.Parent.ImpactFX)
local Light=require(script.Parent.DropLight)
local I={volume=.65,reduced=false}
local V=Vector3.new
local library={tick="volume_slider.ogg",air="action_falling.ogg",snap="action_footsteps_plastic.mp3",thud="action_jump_land.mp3",boom="impact_explosion_03.mp3",spring="action_jump.mp3"}
local sounds={}
for key,file in library do
 local s=Instance.new("Sound")
 s.Name="Drop_"..key
 s.SoundId="rbxasset://sounds/"..file
 s.Parent=game:GetService("SoundService")
 sounds[key]=s
end
local function play(key,pitch,gain)
 local s=sounds[key]
 s:SetAttribute("Gain",gain)
 s.Volume=gain*I.volume
 s.PlaybackSpeed=pitch
 s.TimePosition=0
 if key=="snap" then s.PlaybackRegionsEnabled=true s.PlaybackRegion=NumberRange.new(0,.23) end
 s:Play()
end
function I.volumeStep()
 I.volume=if I.volume==0 then .35 elseif I.volume==.35 then .65 elseif I.volume==.65 then 1 else 0
 for _,s in sounds do s.Volume=(s:GetAttribute("Gain") or 0)*I.volume end
end
local tones={Bamboo={"snap",1.48},Wood={"snap",.8},Brick={"snap",1.65},Rubber={"spring",1.25},Concrete={"boom",1.35},Steel={"tick",.59}}
local phase,tickNumber,round
local emitted,settled={},{}
local function reset()
 FX.clear()
 table.clear(emitted)
 table.clear(settled)
 for _,s in sounds do s:Stop() end
 tickNumber=nil
end
function I.step(s,target,plots,uid)
 local now=workspace:GetServerTimeNow()
 local dt=if s.drop then now-s.drop else 0
 if round~=s.round then reset() round=s.round phase=nil end
 if s.phase~=phase then
  phase=s.phase
  if phase=="RESET" then reset()
  elseif phase=="OBJECT_REVEAL" then play("thud",.85,.38)
  elseif phase=="DROP" and dt<.35 then
   play("snap",1.45,.64)
   play("air",1.55,.27)
  elseif phase=="RESULTS" then
   -- Long impact tails can outlast the drop at accelerated round speeds.
   for _,sound in sounds do sound:Stop() end
   for _,r in s.rows do
    if r.id~=uid then continue end
    if r.hit.alive==0 then play("thud",.63,.52)
    elseif r.rank==1 then
     play("spring",1.02,.48)
     task.delay(.14,function() if phase=="RESULTS" and round==s.round then play("tick",1.34,.52) end end)
     task.delay(.29,function() if phase=="RESULTS" and round==s.round then play("tick",1.88,.58) end end)
    else play("tick",1.22,.48) end
   end
  end
 end
 if phase=="COUNTDOWN" then
  local count=math.ceil(s.deadline-now)
  if count>0 and count~=tickNumber then tickNumber=count play("tick",1.65-.22*count,.58) end
 end
 local base,top
 if s.object==3 and not I.reduced then
  for _,r in s.rows do
   if r.id==target and #r.stack>0 then base=plots[r.plot] top=#r.stack*4 break end
  end
 end
 Light.step(s,base,top,if s.drop then dt else -1,now)
 FX.fall(if s.drop then dt else -1)
 FX.watch(if phase=="DROP" or phase=="RESOLUTION" then target else nil,I.reduced)
 if phase~="DROP" or dt<1.17 then return end
 if sounds.air.IsPlaying then sounds.air:Stop() end
 local layer=math.floor((dt-1.17)/.34)
 local audible=target
 if target==0 then
  audible=s.rows[1] and s.rows[1].id
  for _,r in s.rows do if r.id==uid then audible=uid break end end
 end
 for _,r in s.rows do
  local n=#r.stack
  if r.id==audible and not settled[r.id] and n>r.hit.alive and dt>=1.17+(n-r.hit.alive)*.34+.23 then
   settled[r.id]=true
   play("snap",.62,.27)
  end
  if emitted[r.id]==layer or layer>n-r.hit.alive then continue end
  emitted[r.id]=layer
  local h=n-layer
  local material=r.stack[h]
  local broken=h>r.hit.alive
  if material then
   FX.burst(plots[r.plot]+V(0,h*4,0),material,s.object,broken,I.reduced,
    layer+1,r.hit.alive,r.id,math.max(0,h-r.hit.alive-1),s.drop+1.17+layer*.34)
  end
  if r.id~=audible then continue end
  if layer==0 then
   play("thud",(({1.32,.86,.56,.72,1.02,.62})[s.object] or .8),.85)
   if s.object==2 then play("spring",.66,.4) end
   if s.object==3 then play("boom",.68,.55) elseif s.object==4 then play("tick",.48,.56) end
  end
  if material then
   local tone=tones[material]
   play(tone[1],tone[2],if broken then .67 else .36)
   if broken and tone[1]~="snap" then play("snap",1.1,.34) end
  end
  if h==0 and n>0 then play("boom",.63,.39) end
 end
end

function I.frame(s,r,origin,screen)
 local top=#r.stack*4
 local t=if s.drop then workspace:GetServerTimeNow()-s.drop else -1
 local short=screen.Y<510
 local aspect=screen.X/math.max(1,screen.Y)
 local age=t-1.17
 local surviving=if r.hit then r.hit.alive*4 else top
 local roof=math.max(surviving,top-math.max(0,age)*4/.34)
 local y=roof+15*(1-math.clamp(t/1.17,0,1)^2)
 local zoom=math.clamp((t+.06)/1.23,0,1)
 local objectView=s.phase=="OBJECT_REVEAL"
 local framing=if objectView then .83 elseif s.phase=="RESULTS" then .54 else .62
 local pad=if short then 1.54 else 1.76
 local d=math.max(29,25/aspect,(y+10)*pad)
 if objectView then
  local progress=math.clamp((workspace:GetServerTimeNow()-s.start)/3,0,1)
  d=math.max(32,23/aspect,(top+21)*1.15)*(1-.08*progress)
 end
 if I.reduced then
  d=math.max(27,23/aspect,(top+24)*pad)
  y=top+15 framing=.59
 end
 if aspect<.85 and not I.reduced then
  d=math.max(d,(y+10)*2.15)
  framing=if objectView then .83 else .66
 end
 -- Keep the leaning roof in view during recovery on wide screens.
 local landing=age-(top-surviving)*.085
 local function frame(focus,delta)
  if aspect>=1.35 and r.hit and surviving>0 and not I.reduced then
   local side=if (s.round+r.plot)%2==0 then -1 else 1
   local u=math.clamp(math.min(t,(2.95-landing)/.95),0,1)
   focus+=V(side*d*.29*u*u*(3-2*u),0,0)
  end
  return focus,delta
 end
 if s.object==3 and not I.reduced and top>0 then
  local endHit=age-(#r.stack-1)*.34
  local finale=r.hit and r.hit.alive==0 and endHit>=0
  local pull=if finale then 1-math.exp(-endHit*5) else 0
  local push=math.clamp(t/1.17,0,1)
  d=math.max(41+22*pull,30/aspect,(y+11)*(1.62-.14*push))
  local focus=origin+V(0,y*.65+2.8+pull*4,0)
  local delta=V(.21,.29+.15*push+.13*pull,1)*d
  if finale then
   delta+=V(math.sin(endHit*36)*3,math.sin(endHit*27)*5,-7)*math.exp(-endHit*7)
  end
  return frame(focus,delta)
 end
 local focus=origin+V(0,y*framing+1.5+(if short then .5 else 0),0)
 local delta=V(.18,.23+(if I.reduced then 0 else .09*zoom),1)*d
 if not I.reduced and age>=0 and age<.34 then
  local k=(({.3,.15,.62,.42,.2,.5})[s.object] or .3)*(1-age/.34)^2
  delta+=V(math.sin(age*89),math.cos(age*69),0)*k
 end
 return frame(focus,delta)
end
function I.result(s,r,secs)
 local lead="NO SURVIVORS"
 for _,row in s.rows do
  if row.rank==1 and row.hit.alive>0 then
   local n=row.hit.alive
   local names=s.winners
   if #names>27 then names=#string.split(names," + ").." winners" end
   lead=names.."  •  "..n..(if n==1 then " FLOOR" else " FLOORS")
   break
  end
 end
 local status="Spectating"
 if r then
  local n=r.hit.alive
  local count=n..(if n==1 then " floor" else " floors")
  if n==0 then status="Pancaked!  0 floors"
  elseif r.rank==1 then status="VICTORY!  +1 ★"
  elseif n*2<=#r.stack then status="Held on!  •  "..count.."  #"..r.rank
  else status="#"..r.rank.."  •  "..count.."  •  "..r.hit.hp.." HP" end
 end
 return lead,status.."   /   Next "..secs.."s"
end
return I
