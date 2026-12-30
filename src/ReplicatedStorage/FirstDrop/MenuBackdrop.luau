-- DA-089 live menu backdrop (client only): a slow, blurred camera orbit around a demo tower that is built and
-- smashed by a payload on a loop. Uses the real floor and payload models; every part is local and removed on stop.
-- The camera binds just after DropClient's DropView step, so it only overrides the game camera while running.
local RunService=game:GetService("RunService")
local TweenService=game:GetService("TweenService")
local Players=game:GetService("Players")
local F=script.Parent
local models=require(F:WaitForChild("Models"))
local V=Vector3.new
local KEYS={"Brick","Wood","Steel","Bamboo"}
local SPOT=V(0,6,12.6) -- open floor between the bays and the crowd platform (DA-127), pad top height like the bays
local B={}
local running,gen,folder,blur,angle=false,0,nil,nil,0
local function reduced() return Players.LocalPlayer:GetAttribute("ReducedMotion")==true end
local function parts(m) local o={} for _,d in m:GetDescendants() do if d:IsA("BasePart") then o[#o+1]=d end end return o end

-- Copy bay 1's pad (DropYard parts within the 21-stud pad) under the demo tower, without its bay label
-- With streaming on, the yard may arrive after the menu starts, so this waits and is retried every cycle until it works
local function pad()
 if folder:FindFirstChild("DemoPad") then return end
 local yard=workspace:WaitForChild("DropYard",8)
 local home=require(F:WaitForChild("Plots"))[1]
 if not yard or not folder then return end
 local m=Instance.new("Model")
 m.Name="DemoPad"
 for _,d in yard:GetDescendants() do
  if d:IsA("BasePart") and math.abs(d.Position.X-home.X)<11 and math.abs(d.Position.Z-home.Z)<11 and d.Position.Y<7 then
   local c=d:Clone()
   for _,g in c:GetDescendants() do if g:IsA("SurfaceGui") or g:IsA("BillboardGui") or g:IsA("Decal") then g:Destroy() end end
   c.Anchored=true
   c.Position=d.Position-home+SPOT
   c.Parent=m
  end
 end
 if #m:GetChildren()>0 then m.Parent=folder else m:Destroy() end
end

local function cycle(my)
 local stuff={}
 while running and gen==my do
  for _,o in stuff do o:Destroy() end
  table.clear(stuff)
  pad()
  if not running or gen~=my then break end
  local n=math.random(5,8)
  local floors={}
  for i=1,n do
   local m=models.floor(SPOT+V(0,(i-1)*4,0),i,KEYS[math.random(#KEYS)])
   for _,p in parts(m) do p.Anchored=true p.CanCollide=true end
   m.Parent=folder
   floors[i]=m
   stuff[#stuff+1]=m
  end
  local pay=models.payload(math.random(1,4))
  for _,p in parts(pay) do p.Anchored=true p.CanCollide=false end
  pay.Parent=folder
  stuff[#stuff+1]=pay
  local top=SPOT+V(0,n*4+1,0)
  pay:PivotTo(CFrame.new(top+V(0,34,0)))
  task.wait(1.6)
  if not running or gen~=my then break end
  local cf=Instance.new("CFrameValue")
  cf.Value=pay:GetPivot()
  cf.Changed:Connect(function(c) pay:PivotTo(c) end)
  local fall=TweenService:Create(cf,TweenInfo.new(.8,Enum.EasingStyle.Quad,Enum.EasingDirection.In),{Value=CFrame.new(top)})
  fall:Play()
  fall.Completed:Wait()
  cf:Destroy()
  if not running or gen~=my then break end
  -- Smash: the top floors break loose and scatter, the payload ploughs on down
  local keep=n-math.random(2,4)
  for i=keep+1,n do
   for _,p in parts(floors[i]) do
    p.Anchored=false
    p:ApplyImpulse(V(math.random(-30,30),math.random(5,25),math.random(-30,30))*p.AssemblyMass)
   end
  end
  for _,p in parts(pay) do p.Anchored=false p.CanCollide=true p.AssemblyLinearVelocity=V(0,-60,0) end
  task.wait(4)
 end
end

local function step(dt)
 local cam=workspace.CurrentCamera
 if not cam then return end
 cam.CameraType=Enum.CameraType.Scriptable
 cam.FieldOfView=40
 if not reduced() then angle+=dt*.12 end
 -- sway on the front side only, so the bays and cranes form the background and never block the view
 local a=math.sin(angle)*.85
 local look=SPOT+V(0,12,0)
 cam.CFrame=CFrame.lookAt(look+V(math.sin(a)*46,14,math.cos(a)*46),look)
end

function B.start()
 if running then return end
 running=true
 gen+=1
 folder=Instance.new("Folder")
 folder.Name="MenuDemo"
 folder.Parent=workspace
 blur=Instance.new("BlurEffect")
 blur.Name="MenuBlur"
 blur.Size=16
 blur.Parent=workspace.CurrentCamera
 RunService:BindToRenderStep("MenuBackdrop",Enum.RenderPriority.Camera.Value+2,step)
 task.spawn(cycle,gen)
end

function B.stop()
 if not running then return end
 running=false
 gen+=1
 RunService:UnbindFromRenderStep("MenuBackdrop")
 if blur then blur:Destroy() blur=nil end
 if folder then folder:Destroy() folder=nil end
end

return B
