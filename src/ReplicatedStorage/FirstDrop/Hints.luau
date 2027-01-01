-- DA-026 prototype: three first-round hint cards, once per session (module locals, never persisted).
local Hints={}
local user=game.Players.LocalPlayer
local Budget=require(script.Parent.Materials).Budget
local TEXT={"Tap to build","", "READY locks it in"}
local S,U=require(script.Parent.Style),require(script.Parent.UIKit)
local DELAY=4
local replay=false
local seen,started=false,false
local screen,card,index,token
local advance
local function finish()
 seen,started,index=true,true,nil
 token=(token or 0)+1
 if screen then screen:Destroy() screen=nil end
end
local function showAt(i)
 index=i
 card.Cap.Face.Line.Text=TEXT[i]
 for j=1,3 do card.Cap.Face["Pic"..j].Visible=j==i end
 U.enter(card.Cap.Face)
 token=(token or 0)+1
 local mine=token
 task.delay(DELAY,function() if token==mine then advance() end end)
end
function advance()
 if not index then return end
 if index<#TEXT then showAt(index+1) else finish() end
end
local function ensure(gui)
 if screen then return end
 screen=Instance.new("ScreenGui")
 screen.Name="FirstDropHints"
 screen.ResetOnSpawn=false
 screen.DisplayOrder=6
 screen.Parent=gui
 screen.ScreenInsets=Enum.ScreenInsets.CoreUISafeInsets
 local face
 card,face=U.button(screen,"Hint",finish)
 card.Position=UDim2.fromOffset(9,60)
 card.Size=UDim2.fromOffset(176,44)
 for j,id in {S.material[1],S.icon.coin,S.icon.tick} do U.icon(face,id,.145,.5,26).Name="Pic"..j end
 U.text(face,"Line","",.578,.47,.75,1,16)
end
function Hints.show(state,gui)
 if user:GetAttribute('MenuOpen') then return end
 if user:GetAttribute("TutorialActive") then return finish() end
 if seen then return end
 if not replay and state.profile and state.profile.rounds>0 then return finish() end
 local active=false
 for _,r in state.rows or {} do
  if r.id==user.UserId and not r.ready then active=true end
 end
 local building=state.phase=="BUILDING" and active
 if started and not building then return finish() end
 if building and not started then
  started=true
  TEXT[2]=(state.rules and state.rules.budget or Budget).." credits total"
  ensure(gui)
  showAt(1)
 end
end
user:GetAttributeChangedSignal("TutorialActive"):Connect(function()
 if screen and user:GetAttribute("TutorialActive") then finish() end
end)
local function settings()
 if user:GetAttribute("ResetHints") then
  finish()
  seen,started,replay=false,false,true
  user:SetAttribute("ResetHints",nil)
 end
 if screen then screen.Enabled=not user:GetAttribute("MenuOpen") end
end
user:GetAttributeChangedSignal("ResetHints"):Connect(settings)
user:GetAttributeChangedSignal("MenuOpen"):Connect(settings)
settings()
Hints.dismiss=finish
return Hints
