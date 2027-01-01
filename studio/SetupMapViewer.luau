-- Edit only. Run after CheckYard and installing startup scripts. Re-run to refresh just signs and yard props.
assert(game.RunService:IsEdit() and (game.PlaceId==0 or (game.PlaceId==133893526452208 and game.GameId==10797496419)))
local yard=workspace.DropYard
local store=game.ServerStorage.SceneryStore
local maps=require(game.ReplicatedStorage.FirstDrop.Maps:Clone())
local display=workspace:FindFirstChild("MapDisplay") or Instance.new("Folder")
assert(not display.Parent or display:GetAttribute("DA150"),"Unexpected MapDisplay")
local V,C=Vector3.new,CFrame.new
local function measure(model)
 local lo,hi,count=math.huge,-math.huge,0
 for _,p in model:GetDescendants() do
  if p:IsA("BasePart") then
   local cf,s=p.CFrame,p.Size
   local dx=(math.abs(cf.XVector.X)*s.X+math.abs(cf.YVector.X)*s.Y+math.abs(cf.ZVector.X)*s.Z)/2
   lo,hi=math.min(lo,p.Position.X-dx),math.max(hi,p.Position.X+dx)
   count+=1
  end
 end
 return lo,hi,count
end
local style=require(game.ReplicatedStorage.FirstDrop.Style:Clone())
local colors={Harbour={"033154","73d9ff"},Rooftop={"542136","ff9847"},Moon={"22265f","bc9afe"},Everest={"123354","ddfaff"},Underwater={"034340","57efad"}}
local function sign(parent,m,x,near)
 local colors=colors[m.id] or colors.Harbour
 local p=Instance.new("Part")
 p.Name=if near then m.id.."Yard" else m.id p.Anchored=true p.Locked=true p.CanQuery=false p.CanTouch=false p.CanCollide=false p.Transparency=1
 p.Size=if near then V(42,8,1) else V(1620,310,1)
 p.CFrame=C(x,if near then 5 else 0,if near then 49 else 1660)*CFrame.Angles(-.79,0,0)
 p.Parent=parent
 local tag=Instance.new("SurfaceGui",p)
 tag.Face=Enum.NormalId.Back tag.CanvasSize=Vector2.new(860,165)
 tag.SizingMode=Enum.SurfaceGuiSizingMode.FixedSize tag.MaxDistance=if near then 500 else 50000
 tag.LightInfluence=0
 local label=Instance.new("TextLabel",tag)
 label.Size=UDim2.fromScale(1,1) label.BackgroundColor3=Color3.fromHex(colors[1])
 label.TextColor3=Color3.fromHex(colors[2]) label.FontFace=style.big label.TextSize=96
 label.Text=string.upper(m.name)
 Instance.new("UICorner",label)
end

local signs,yards=Instance.new("Folder"),Instance.new("Folder")
signs.Name="DisplaySigns" yards.Name="DisplayYards"
local plan={}
local edge=0
for _,m in maps do
 local here=display:FindFirstChild(m.set)
 local stored=store:FindFirstChild(m.set)
 assert(not (here and stored),m.set.." duplicated")
 local root=here or stored or yard.Scenery:FindFirstChild(m.set)
 assert(root and root:IsA("Model"),m.set.." missing")
 local home=if here then here:GetAttribute("MapHome") else root:GetPivot()
 local x=if here then here:GetAttribute("DisplayX") else 0
 local lo,hi,n=measure(if m.home then root else yard)
 if m.home then
  assert(n==m.parts and (home.Position-m.home).Magnitude<.01,m.set.." count or home")
  assert(root:GetPivot():FuzzyEq(home+V(x,0,0),.000001),m.set.." moved")
  lo-=x hi-=x
  if not here then x=math.ceil(edge+180-lo) end
  assert(x+lo>=edge+179.99,m.set.." overlaps previous display")
  local y=yard:Clone()
  y.Scenery:Destroy() y.Harbor:Destroy()
  y.Name=m.set
  y:PivotTo(y:GetPivot()+V(x,0,0))
  y.Parent=yards
  if not here then table.insert(plan,{root=root,x=x,home=home}) end
 else
  assert(root==yard.Scenery.Harbour and select(3,measure(root))==m.parts)
  hi=math.max(hi,workspace.Baseplate.Position.X+workspace.Baseplate.Size.X/2)
 end
 sign(signs,m,x)
 sign(signs,m,x,true)
 edge=x+hi
end
require(game.ServerScriptService.GameLighting:Clone()).stage()
local ch=game:GetService("ChangeHistoryService")
local rec=ch:TryBeginRecording("Stage real maps")
local ok,err=pcall(function()
 display.Name="MapDisplay"
 display:SetAttribute("DA150",true)
 display.Parent=workspace
 for _,item in plan do
  local root=item.root
  root:SetAttribute("MapHome",item.home)
  root:SetAttribute("DisplayX",item.x)
  root:PivotTo(item.home+V(item.x,0,0))
  root.Parent=display
 end
 for _,folder in {yards,signs} do
  local old=display:FindFirstChild(folder.Name)
  if old then old:Destroy() end
  folder.Parent=display
 end
 display:SetAttribute("Right",edge)
end)
if rec then ch:FinishRecording(rec,if ok then Enum.FinishRecordingOperation.Commit else Enum.FinishRecordingOperation.Cancel) end
assert(ok,err)
return "Staged "..#plan.." sets, right edge "..edge
