return function(root,kit)
 local V,C=Vector3.new,CFrame.new
 local k=kit(root)
 -- A sealed, unlit star field. The stars themselves are drawn locally.
 local sky=Instance.new("Folder",root)
 sky.Name="Firmament"
 for _,axis in {V(0,0,-1),V(1,0,0),V(-1,0,0),V(0,1,0),V(0,-1,0),V(0,0,1)} do
  local wall=k.glow(0,0,0,2048,2048,1,"080F30","Night")
  wall.CFrame=CFrame.lookAt(axis*1020,V(),if axis.Y==0 then V(0,1,0) else V(0,0,1))
  wall.Parent=sky
 end
 local anchor=k.box(762,395,-548,1,1,1,"112762","Earth")
 anchor.Transparency=1
 local world=k.glow(-680,386,-705,65,65,65,"F59057","Ember",Enum.PartType.Ball)
 k.disc(-680,386,-705,103,2,"FFBD76").CFrame*=CFrame.Angles(.3,.12,.15)
 for i=1,4 do
  local tail=k.glow(0,0,-820,2,2,80,"FFCB93","Meteor")
  tail.Transparency=1
 end
end
