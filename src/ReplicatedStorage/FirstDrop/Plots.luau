local plots={}
for i=1,6 do
 local x=(i-3.5)*24
 plots[i]=Vector3.new(x,6,math.abs(x)*.19-10)
end
return plots
