return function(parent,pos,size,hex,mat,name)
 local p=Instance.new("Part")
 p.Name=name or "Trim"
 p.Anchored=true
 p.CanCollide=false
 p.CanTouch=false
 p.CanQuery=false
 p.Size=size
 p.CFrame=if typeof(pos)=="CFrame" then pos else CFrame.new(pos)
 p.Color=Color3.fromHex(hex)
 p.Material=Enum.Material[mat or "SmoothPlastic"]
 p.TopSurface=Enum.SurfaceType.Smooth
 p.BottomSurface=Enum.SurfaceType.Smooth
 p.Parent=parent
 return p
end
