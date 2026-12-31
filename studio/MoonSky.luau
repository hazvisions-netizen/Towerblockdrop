return function(root,kit)
 local V,C,A=Vector3.new,CFrame.new,CFrame.Angles
 local k=kit(root)
 -- A sealed, unlit star field. The stars themselves are drawn locally.
 local sky=Instance.new("Folder",root)
 sky.Name="Firmament"
 for _,axis in {V(0,0,-1),V(1,0,0),V(-1,0,0),V(0,1,0),V(0,-1,0),V(0,0,1)} do
  local wall=k.glow(0,0,0,2048,2048,1,"020311","Night")
  wall.CFrame=CFrame.lookAt(axis*1020,V(),if axis.Y==0 then V(0,1,0) else V(0,0,1))
  wall.Parent=sky
 end
 local anchor=k.box(795,399,-548,1,1,1,"112762","Earth")
 anchor.Transparency=1
end
