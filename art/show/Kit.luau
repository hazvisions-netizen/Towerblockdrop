-- Client-only Studio review page. Outside src, never shipped.
assert(game.RunService:IsStudio() and game.RunService:IsClient())
local g=game.Players.LocalPlayer.PlayerGui
local F=game.ReplicatedStorage.FirstDrop
local U,S,M=require(F.UIKit),require(F.Style),require(F.Materials)
if g:FindFirstChild("Kit") then g.Kit:Destroy() end
local a=Instance.new("ScreenGui",g) a.Name="Kit" a.DisplayOrder=100 a.ScreenInsets=Enum.ScreenInsets.None
local b=U.new("Frame",a,"Page") b.BackgroundColor3=S.grey b.BackgroundTransparency=0
local function at(o,x,y,w,h) o.Position=UDim2.fromOffset(x,y) o.Size=UDim2.fromOffset(w,h) return o end
local t=at(U.plate(b,"Strip",S.dark,5),20,10,804,45)
U.text(t.Face,"Title","DEMOLITION SHOW",.22,.5,.4,1,31,S.yellow,true)
for i=1,6 do U.icon(t.Face,S.material[i],.44+i*.08,.5,44) end
for i,k in {"NORMAL","PRESSED","SELECTED","LOCKED","DISABLED"} do
 local x=28+(i-1)*160
 local paint,h=U.card(b,"Brick",3,M.Brick,function() end)
 at(h,x+25,108,92,68)
 paint(i==3,i>3)
 local r,face=U.button(b,"Ready",function() end,i<5) at(r,x+6,193,130,51)
 U.text(face,"Label","READY!",.5,.5,1,1,30,i==5 and S.grey or S.white,true)
 if i==2 then h.Cap.Face.Position=UDim2.fromOffset(0,5) face.Position=UDim2.fromOffset(0,8) end
 if i==5 then h.Interactable=false r.Interactable=false end
 at(U.text(b,"Name",k,0,0,1,1,15,S.black),x+70,268,144,21)
end
for i=1,14 do U.icon(b,i,(40+(i-1)*58)/844,.81,47) end
for i,v in {"WEIGHT","POWER","SIZE","BOUNCE"} do local z,fill=U.bar(b,v) at(z,28+(i-1)*100,342,99,36) fill(6-i) end
local orange=at(U.plate(b,"Band",S.hot,4),445,342,365,36)
U.text(orange.Face,"Title","ANVIL",.5,.5,1,1,28,S.white,true)
U.icon(orange.Face,14,.17,.5,72,34).ImageColor3=S.black
U.icon(orange.Face,14,.83,.5,72,34).ImageColor3=S.black
return tostring(g.ScreenOrientation)
