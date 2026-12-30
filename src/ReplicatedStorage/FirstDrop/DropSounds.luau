-- DA-093 layered destruction sounds (client). Crane release, payload whoosh, impact body, material break,
-- debris tail and win sting. Roblox-licensed ProSoundEffects and APM library audio plus Roblox engine sounds;
-- IDs and sources are listed in docs/AUDIO.md. Sounds are 3D at their bay, follow the game volume (Impact.volume),
-- pick one of 2-3 variations with a small pitch change, and repeats of the same layer are softened and capped so
-- six bays dropping together do not clip.
local SoundService=game:GetService("SoundService")
local impact=require(script.Parent:WaitForChild("Impact"))
local S={}
local function id(n) return "rbxassetid://"..n end
-- {ids, gain, pitch, seconds kept before the fade}
local SETS={
 release={{id(9125819208),id(9116541162)},.45,1.15,.8},
 whoosh={{id(9120724273),id(9120724450),id(9120728453)},.4,1,1.1},
 heavy={{id(9116488438),id(9118588165)},.85,.82,1.4},
 light={{id(9117972730),id(9118588165)},.6,1.05,1},
 Wood={{id(9120805690),id(9120861156),id(9120861396)},.55,1,1},
 Bamboo={{id(9120861591),id(9120862720)},.5,1.35,.8},
 Brick={{id(9125869548),id(9125869505),id(9119044475)},.55,1,1},
 Concrete={{id(9118588165),id(9119037874)},.6,.85,1.1},
 Steel={{id(9116541162),id(9116521880),id(9125819216)},.5,1,1.2},
 Rubber={{"rbxasset://sounds/action_jump.mp3",id(9117972730)},.5,.9,.7},
 debris={{id(9119037874),id(9120849469),id(9118770617)},.42,.95,1.6},
 win={{id(1847254868)},.55,1,2.6},
}
local HEAVY={[3]=true,[4]=true,[6]=true} -- anvil, safe, kettlebell: deeper body
local rng=Random.new()
local recent={}
local voices=0
local MAX=24
local function play(name,at,gain,pitch)
 local set=SETS[name]
 if not set or impact.volume<=0 or voices>=MAX then return end
 local now=os.clock()
 local r=recent[name]
 if r and now-r.t<.12 then
  r.n+=1
  if r.n>3 then return end
 else
  recent[name]={t=now,n=1}
  r=recent[name]
 end
 local s=Instance.new("Sound")
 s.SoundId=set[1][rng:NextInteger(1,#set[1])]
 s.Volume=set[2]*(gain or 1)*impact.volume/math.sqrt(r.n)
 s.PlaybackSpeed=set[3]*(pitch or 1)*rng:NextNumber(.94,1.06)
 s.RollOffMaxDistance=320
 s.RollOffMinDistance=24
 local holder
 if at then
  holder=Instance.new("Attachment")
  holder.WorldPosition=at
  holder.Parent=workspace.Terrain
  s.Parent=holder
 else
  s.Parent=SoundService
 end
 voices+=1
 s:Play()
 task.delay(set[4],function()
  for k=1,5 do s.Volume*=.55 task.wait(.04) end
  s:Destroy()
  if holder then holder:Destroy() end
  voices-=1
 end)
end
function S.release(at) play("release",at) end
function S.whoosh(at,object) play("whoosh",at,1,if HEAVY[object] then .85 else 1.05) end
function S.hit(at,object) play(if HEAVY[object] then "heavy" else "light",at) end
function S.floor(kind,at,broken) play(if SETS[kind] then kind else "Wood",at,if broken then 1 else .45,if broken then 1 else 1.15) end
function S.debris(at) play("debris",at) end
function S.win() play("win") end
return S
