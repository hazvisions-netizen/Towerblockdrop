-- DA-086/DA-087 client UI sounds and menu music. Roblox-made SFX and a Roblox-licensed music track.
-- Volume follows Impact.volume (the game's volume setting); hover is throttled so fast mouse moves do not spam.
local SoundService=game:GetService("SoundService")
local TweenService=game:GetService("TweenService")
local impact=require(script.Parent:WaitForChild("Impact"))
local UISounds={}
local IDS={
 hover="rbxassetid://10066931761", -- RBLX UI Hover 01 (Roblox)
 click="rbxassetid://15675059323", -- Roblox_UI_Bright_Click (Roblox)
 music="rbxassetid://131975785801529", -- "silly happy energetic playful background" (DistrokidOfficial)
}
local BASE={hover=.35,click=.6,music=.35}
local sounds={}
local function get(name)
 local s=sounds[name]
 if not s then
  s=Instance.new("Sound")
  s.Name="UI_"..name
  s.SoundId=IDS[name]
  s.Volume=BASE[name]
  s.Looped=name=="music"
  s.Parent=SoundService
  sounds[name]=s
 end
 return s
end
local function level() return math.clamp(impact.volume or 1,0,1) end
local lastHover=0
function UISounds.hover()
 local t=os.clock()
 if t-lastHover<.08 or level()==0 then return end
 lastHover=t
 local s=get("hover") s.Volume=BASE.hover*level() s:Play()
end
function UISounds.click()
 if level()==0 then return end
 local s=get("click") s.Volume=BASE.click*level() s:Play()
end
local fade
function UISounds.music(on)
 local s=get("music")
 if fade then fade:Cancel() end
 if on then
  if not s.IsPlaying then s.Volume=0 s:Play() end
  fade=TweenService:Create(s,TweenInfo.new(1),{Volume=BASE.music*level()})
 else
  fade=TweenService:Create(s,TweenInfo.new(.8),{Volume=0})
  fade.Completed:Connect(function(state) if state==Enum.PlaybackState.Completed and s.Volume==0 then s:Pause() end end)
 end
 fade:Play()
end
-- Keep music in step with the volume setting while it plays.
function UISounds.refresh()
 local s=sounds.music
 if s and s.IsPlaying and (not fade or fade.PlaybackState~=Enum.PlaybackState.Playing) then s.Volume=BASE.music*level() end
end
return UISounds
