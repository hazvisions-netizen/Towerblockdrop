-- Presentation only. Live rounds and practice can point at their own actual widgets.
local U,S=require(script.Parent.UIKit),require(script.Parent.Style)
local at,px=UDim2.fromScale,UDim2.fromOffset
local lines={{"TAP A ","MATERIAL",""},{"STACK HIGH, THEN ","READY!",""},{"CHECK THE ","STATS","!"},nil,
 {"MOST ","FLOORS LEFT"," WINS!"},{"GO ","STRONGER"," AT THE BOTTOM!"}}
return function(gui,finish)
 local shade=U.new("Frame",gui,"Shade")
 shade.BackgroundColor3=S.black
 shade.BackgroundTransparency=.884
 shade.Position=px(-200,-100)
 shade.Size=UDim2.new(1,400,1,200)
 gui.ClipToDeviceSafeArea=false
 shade.Active=false
 local skip,f=U.button(gui,"Skip",finish)
 skip.AnchorPoint=Vector2.xAxis
 skip.Size=px(73,46)
 U.text(f,"Title","SKIP",.5,.48,1,1,21)
 local tip=U.plate(gui,"Tip",S.dark,4)
 tip.AnchorPoint=Vector2.new(.5,1)
 local title=U.text(tip.Face,"Hint","",.525,.46,.913,.95,24,S.white)
 title.RichText=true
 local tape=U.new("Frame",tip.Face,"Tape")
 tape.BackgroundColor3=S.yellow
 tape.BackgroundTransparency=0
 tape.Position=at(.054,.5)
 tape.AnchorPoint=Vector2.one*.5
 tape.Rotation=12
 tape.Size=px(9,43)
 for i=-1,1 do
  local stripe=U.new("Frame",tape,"Stripe")
  stripe.Size=at(1,.151)
  stripe.Position=at(0,.43+i*.32)
  stripe.BackgroundTransparency=0
  stripe.BackgroundColor3=S.black
 end
 local arrow=U.new("Frame",gui,"Pointer")
 arrow.AnchorPoint=Vector2.new(.5,1)
 arrow.Size=px(38,41)
 local zoom=Instance.new("UIScale",arrow)
 for i,color in {S.black,S.white,S.hot[1]} do
  local w=23-i*3
  local stem=U.new("Frame",arrow,"Stem")
  stem.AnchorPoint=Vector2.xAxis*.5
  stem.Size=px(w,24)
  stem.Position=UDim2.new(.5,0,0,i*1.6)
  stem.BackgroundColor3=color
  stem.BackgroundTransparency=0
  for j=0,9 do
   local point=U.new("Frame",arrow,"Point")
   point.BackgroundTransparency=0
   point.BackgroundColor3=color
   point.AnchorPoint=Vector2.xAxis*.5
   point.Size=px((10-j)*(4.02-i*.43),3)
   point.Position=UDim2.new(.5,0,0,16+i*1.39+j*(2.56-i*.36))
  end
 end
 local glow=U.new("Frame",gui,"Glow")
 -- Four narrow luminous edges keep the original icon, price and stats untinted.
 local function edge(x,y,w,h,angle)
  local bar=U.new("Frame",glow,"Edge")
  bar.Position=at(x,y)
  bar.AnchorPoint=Vector2.one*.5
  bar.Size=UDim2.new(w,if w==0 then 17 else 0,h,if h==0 then 17 else 0)
  bar.Rotation=angle
  bar.BackgroundColor3=S.yellow
  bar.BackgroundTransparency=0
  local fade=Instance.new("UIGradient",bar)
  fade.Rotation=if h==0 then 90 else 0
  local k=NumberSequenceKeypoint.new
  fade.Transparency=NumberSequence.new({k(0,1),k(.37,.59),k(.44,0),k(.56,0),k(.63,.59),k(1,1)})
  return bar
 end
 local left,right=edge(0,.5,0,1.03,12),edge(1,.5,0,1.03,12)
 local upper,lower=edge(.5,0,1,0,0),edge(.5,1,1,0,0)
 local last
 return function(active,step,target,plot,budget)
  gui.Enabled=active
  if not active then last=nil return end
  local size=gui.AbsoluteSize
  local top=game.GuiService:GetGuiInset().Y
  skip.Position=UDim2.new(1,-6,0,if top>=46 then -top+1 else 55)
  local info=lines[step]
  local pointing=step<=3 and target~=nil
  local result=step>=5
  tip.Visible=info~=nil and (pointing or result)
  glow.Visible=pointing
  arrow.Visible=pointing
  shade.Visible=pointing
  if not tip.Visible then last=nil return end
  local k=math.clamp(math.min(size.X/765,size.Y/336),.91,1.85)
  local w=({263,259,204,0,273,342})[step]*k
  local x,y=size.X-w*.5-9,size.Y-12
  if pointing then
   local pos=target.AbsolutePosition-gui.AbsolutePosition
   local span=target.AbsoluteSize
   -- Use an outer stat opposite the player, keeping the centre of the yard clear.
   local point=if step~=3 then .5 elseif (plot or 1)<=3 then .875 else .125
   local cx=pos.X+span.X*point
   glow.Position=px(pos.X,pos.Y)
   local inset=span.Y*.103
   glow.Size=px(span.X,span.Y)
   upper.Size=px(span.X-2*inset+7,17)
   lower.Size=upper.Size
   upper.Position=px(span.X*.5+inset,0)
   lower.Position=px(span.X*.5-inset,span.Y)
   left.Position=px(inset-3,span.Y*.5)
   right.Position=px(span.X-inset+3,span.Y*.5)
   arrow.Position=px(cx,pos.Y-2)
   zoom.Scale=k
   x=math.clamp(cx,w*.5+6,size.X-w*.5-6)
   y=pos.Y-50*k
  end
  tip.Position=px(x,y)
  tip.Size=px(w,46*k)
  tape.Size=px(10*k,44*k)
  title.TextSize=math.floor(25*k)
  if step~=last then
   local prefix=if step==1 and budget then budget.." CREDITS · TAP " else info[1]
   local key=if step==1 and budget then "WOOD" else info[2]
   title.Text=prefix..'<font color="#'..S.yellow:ToHex()..'">'..key..'</font>'..info[3]
   U.pop(tip.Face,.86)
   last=step
  end
 end
end
