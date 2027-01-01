-- One off-centre caption at a time. The existing hit clock owns the verdict.
local U,S=require(script.Parent.UIKit),require(script.Parent.Style)
local gui=Instance.new("ScreenGui")
gui.Name="ImpactWords"
gui.ResetOnSpawn=false
gui.DisplayOrder=6
gui.Parent=game.Players.LocalPlayer.PlayerGui
local word=U.text(gui,"Caption","",.76,.16,.38,.17,34,S.yellow,true)
word.UIStroke.Thickness=4
word.Visible=false
local last,shown,quiet
local Words={}
function Words.show(hit,reduced)
 local ready=hit and hit.word and (reduced or not hit.showAt or workspace:GetServerTimeNow()>=hit.showAt)
 if last==hit and shown==ready and quiet==reduced then return end
 last,shown,quiet=hit,ready,reduced
 if not hit or (not ready and hit.n==0) then
  if word.Visible and not reduced then
   U.tween(word,S.time.leave,{TextTransparency=1})
   U.tween(word.UIStroke,S.time.leave,{Transparency=1})
  else word.Visible=false end
  return
 end
 word.Text=if ready then hit.word else hit.n.." SMASHED"
 word.TextColor3=if ready and hit.word~="PANCAKED!" then S.green else S.yellow
 word.Rotation=-5
 word.Visible=true
 word.TextTransparency=0
 word.UIStroke.Transparency=0
 local screen=gui.AbsoluteSize
 word.TextSize=math.clamp(math.min(screen.Y*(if ready then .17 else .104+.006*hit.n),screen.X*.062),24,95)
 if not reduced then U.pop(word,1.23) end
end
return Words
