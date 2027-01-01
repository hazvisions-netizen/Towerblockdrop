local plots=require(script.Parent.Plots)
local impact=require(script.Parent.Impact)
local V=Vector3.new
local view={target=0}
function view.move(state,delta)
 if delta==0 then
  if view.target==0 then
   for _,r in state.rows do
    if r.id==game.Players.LocalPlayer.UserId then view.target=r.id break end
   end
  else view.target=0 end
  return
 end
 local n=#state.rows
 if n==0 then return end
 local at=0
 for i,r in state.rows do if r.id==view.target then at=i end end
 if at==0 and delta<0 then at=1 end
 view.target=state.rows[(at+delta-1)%n+1].id
end
local framing=false
function view.apply(state,instant)
 local camera=workspace.CurrentCamera
 if not camera then return end
 camera.CameraType=Enum.CameraType.Scriptable
 local lastFov=camera.FieldOfView
 camera.FieldOfView=46
 local screen=camera.ViewportSize
 local ratio=screen.X/math.max(screen.Y,1)
 local target
 for _,r in state.rows do if r.id==view.target then target=r end end
 local focus,offset
 if target then
  local build=state.phase=="BUILDING"
  local h=#target.stack*4
  local top=if build then math.max(14,h) else h+19
  local d=math.max(36/ratio,(top+9)*(if build then 1.87 else 1.59))
  focus=plots[target.plot]+V(0,top*.5+(if screen.Y<510 then -d*(if build then .063 else .01) else 0),0)
  offset=V(.24,.44,1)*d
  if not build then focus,offset=impact.frame(state,target,plots[target.plot],screen) end
 else
  view.target=0
  focus=V(0,22,0)
  offset=V(0,.37,1)*math.max(102,183/ratio)
 end
 local cf=CFrame.lookAt(focus+offset,focus)
 local phase=state.phase
 local crowd=not target or phase=="OBJECT_REVEAL" or phase=="COUNTDOWN" or phase=="RESULTS"
 local t=if phase=="DROP" and state.drop then (workspace:GetServerTimeNow()-state.drop)/.94 else 1
 if crowd or (t<1 and not impact.reduced) then
  -- Fit the rail and the back row even when everyone runs to the ends.
  local z=math.max(55,35+42/(ratio*.80),if target then 0 else 3+72/(ratio*.80))
  local y=10+(z-27)*.29
  local eye=V(0,y,z)
  -- Put the rail just below the stat card in portrait.
  local aim=V(0,if ratio<.85 then y+1 elseif phase=="RESULTS" then 17 else 25,0)
  local u=if crowd then 0 else math.clamp(t,0,1)
  u=u*u*(3-2*u)
  camera.FieldOfView=77-31*u
  focus=aim:Lerp(focus,u)
  cf=CFrame.lookAt(eye:Lerp(cf.Position,u)+V(0,10*4*u*(1-u),0),focus)
  instant=true
 end
 -- Frame the right-hand safe area. Fit the nearer rail as well as both outer bays.
 if phase=="RESULTS" then
  local z=108
  focus=V(-53,17,0)
  cf=CFrame.lookAt(V(-53,29,z),focus)
  camera.FieldOfView=math.deg(2*math.atan(1.36/ratio))
  framing=true
 elseif framing and phase~="RESET" then
  framing=false
 end
 if framing and not impact.reduced then
  camera.FieldOfView=lastFov+(camera.FieldOfView-lastFov)*.17
  instant=false
 end
 camera.CFrame=if instant or impact.reduced then cf else camera.CFrame:Lerp(cf,.17)
 camera.Focus=CFrame.new(focus)
end
return view
