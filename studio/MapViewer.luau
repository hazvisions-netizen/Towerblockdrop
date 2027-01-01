-- Editor-local camera and visibility. No game code runs in the plugin.
return function(id)
 if not game.RunService:IsEdit() then return end
 local d=workspace:FindFirstChild("MapDisplay")
 if not d or not d:GetAttribute("DA150") then return end
 local all=id=="ALL MAPS"
 for _,v in d:GetDescendants() do
  if v:IsA("BasePart") and (v.Name=="Night" or v.Name=="Sky") then
   v.LocalTransparencyModifier=if all then 1 else 0
  end
 end
 local cam=workspace.CurrentCamera
 local ratio=math.max(.5,cam.ViewportSize.X/math.max(1,cam.ViewportSize.Y))
 local V=Vector3.new
 local at,offset,fov
 if id=="ALL MAPS" then
  local width=d:GetAttribute("Right")+1100
  at=V(width/2-1100,0,0)
  fov=28
  offset=V(0,.67,.742)*math.max(9900,width*2.28/ratio)
 else
  local root=d:FindFirstChild(id)
  local x=if id=="Harbour" then 0 else root and root:GetAttribute("DisplayX")
  if not x then return end
  at=V(x,16,0)
  offset=V(.22,.52,1)*math.max(147,216/ratio)
  fov=54
 end
 cam.Focus=CFrame.new(at)
 cam.FieldOfView=fov
 cam.CFrame=CFrame.lookAt(at+offset,at)
end
