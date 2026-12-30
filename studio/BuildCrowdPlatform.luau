-- DA-127 crowd platform (Haz half of DA-117). Idempotent. Run in the Studio command bar (Edit mode) after the
-- other yard scripts. Rebuilds Workspace.DropYard.Crowd: a raised deck on the front strip facing the towers,
-- a blue railing on the tower side and both ends, an orange edge line, and invisible walls so players can run
-- and jump on it but cannot fall off or reach the towers. Bounds must match CROWD in ServerScriptService/Rounds.
local F=game.ReplicatedStorage.FirstDrop
local part=require(F.Parts)
local V=Vector3.new
local X0,X1,Z0,Z1,TOP=-38,38,23,35,5 -- deck top y; the yard floor is y 4
local yard=workspace:FindFirstChild("DropYard")
assert(yard and yard:IsA("Model"),"DropYard model missing")
local old=yard:FindFirstChild("Crowd")
if old then old:Destroy() end
local m=Instance.new("Model")
m.Name="Crowd"
m.Parent=yard
local n=0
local function box(at,size,hex,mat,name)
 local p=part(m,at,size,hex,mat,name)
 p.Locked=true
 n+=1
 return p
end
local cx,cz,w,d=(X0+X1)/2,(Z0+Z1)/2,X1-X0,Z1-Z0
local deck=box(V(cx,TOP-.5,cz),V(w,1,d),"E9E1D3","Concrete","Deck")
deck.CanCollide=true
deck.CanQuery=true
box(V(cx,TOP+.01,Z0+.5),V(w,.02,.5),"F28C28","SmoothPlastic","EdgeLine")
-- Blue railing: tower side (Z0) and both ends; the back is the existing yard railing at z 36
local blue="2756AD"
for x=X0,X1,4 do box(V(x,TOP+1.75,Z0),V(.6,3.5,.6),blue,"SmoothPlastic","RailPost") end
for _,y in {TOP+1.6,TOP+3.3} do box(V(cx,y,Z0),V(w,.5,.6),blue,"SmoothPlastic","Rail") end
for _,x in {X0,X1} do
 for z=Z0,Z1,4 do box(V(x,TOP+1.75,z),V(.6,3.5,.6),blue,"SmoothPlastic","RailPost") end
 for _,y in {TOP+1.6,TOP+3.3} do box(V(x,y,cz),V(.6,.5,d),blue,"SmoothPlastic","Rail") end
end
-- Invisible walls keep everyone on the deck
local function wall(at,size)
 local p=box(at,size,"FFFFFF","SmoothPlastic","CrowdWall")
 p.Transparency=1
 p.CanCollide=true
end
wall(V(cx,TOP+10,Z0-.5),V(w+2,20,1))
wall(V(cx,TOP+10,Z1+.5),V(w+2,20,1))
wall(V(X0-.5,TOP+10,cz),V(1,20,d+2))
wall(V(X1+.5,TOP+10,cz),V(1,20,d+2))
-- DA-029 jersey barriers stood where the deck now is; move them behind the yard railing
local moved=0
local props=yard:FindFirstChild("Playground") and yard.Playground:FindFirstChild("Props")
if props then
 for _,b in props:GetChildren() do
  local p=b:GetPivot().Position
  if b.Name:find("jersey_barrier") and p.X>X0-2 and p.X<X1+2 and p.Z>Z0-2 and p.Z<Z1+2 then
   b:PivotTo(b:GetPivot()+V(0,0,38.6-p.Z))
   moved+=1
  end
 end
end
local s=("BuildCrowdPlatform: %d parts, %d barriers moved"):format(n,moved)
print(s)
return s
