local S=require(script.Parent.Style)
local function motion() return require(script.Parent.Impact) end
local Tween=game:GetService("TweenService")
local U,I,T,Z={},S.icon,S.time,S.size
local offset,scale=UDim2.fromOffset,UDim2.fromScale
local mid=Vector2.one*.5

function U.new(class,parent,name)
 local o=Instance.new(class)
 o.Name=name
 o.BackgroundTransparency=1
 o.BorderSizePixel=0
 o.Size=scale(1,1)
 o.Parent=parent
 return o
end

function U.tween(o,t,props,ease)
 local a=Tween:Create(o,TweenInfo.new(t,ease or Enum.EasingStyle.Quad),props)
 a:Play()
 return a
end

-- A single voice. Impact already supplies the reveal hit and countdown ticks.
local voice=Instance.new("Sound",game:GetService("SoundService"))
voice.Name="ShowControls"
local cues={press={"volume_slider.ogg",1.6,.39},arrive={"action_jump_land.mp3",1.8,.26},
 deny={"volume_slider.ogg",.62,.51},ready={"action_jump.mp3",1.38,.48}}
function U.cue(key)
 local cue=cues[key]
 voice:Stop()
 if motion().volume<=0 then return end
 voice.SoundId="rbxasset://sounds/"..cue[1]
 voice.PlaybackSpeed=cue[2]
 voice.Volume=cue[3]*motion().volume
 voice:Play()
end

function U.icon(p,id,x,y,w,h)
 local pic=U.new("ImageLabel",p,"Icon")
 pic.AnchorPoint=mid
 pic.Position=scale(x,y)
 pic.Size=offset(w,h or w)
 if id>16 then
  pic.Image="rbxassetid://"..id
  pic.ScaleType=Enum.ScaleType.Fit
 else
  pic.Image=S.atlas
  pic.ImageRectSize=Vector2.new(240,240)
  pic.ImageRectOffset=Vector2.new((id-1)%4*256+8,(id-1)//4*256+8)
 end
 return pic
end

-- Only stretch the flat middle. SliceScale keeps both end caps at 12 degrees.
local function layer(p,name,y)
 local a=U.new("ImageLabel",p,name)
 a.Image=S.mask
 a.AnchorPoint=Vector2.zero
 a.Position=offset(0,y)
 a.Size=scale(1,1)
 a.ScaleType=Enum.ScaleType.Slice
 a.SliceCenter=Rect.new(54,119,186,121)
 local function fit() a.SliceScale=math.max(.01,a.AbsoluteSize.Y/240) end
 a:GetPropertyChangedSignal("AbsoluteSize"):Connect(fit)
 fit()
 return a
end
function U.paint(p,palette)
 p.Face.Plate.UIGradient.Color=ColorSequence.new(palette[1],palette[2])
 p.Edge.ImageColor3=palette[3]
end
function U.plate(p,name,palette,lip)
 local base=U.new("Frame",p,name)
 local shadow=layer(base,"Shadow",lip+4)
 shadow.ImageColor3=S.black
 shadow.ImageTransparency=.51
 local edge=layer(base,"Edge",lip)
 local face=U.new("Frame",base,"Face")
 local gradient=Instance.new("UIGradient",layer(face,"Plate",0))
 gradient.Rotation=90
 local shine=layer(face,"Shine",0)
 shine.ImageTransparency=.32
 local glint=Instance.new("UIGradient",shine)
 glint.Rotation=90
 local point=NumberSequenceKeypoint.new
 glint.Transparency=NumberSequence.new({point(0,.15),point(.035,.4),point(.04,.83),point(.52,1),point(1,1)})
 U.paint(base,palette)
 return base
end
function U.text(p,name,str,x,y,w,h,size,c,big)
 local a=U.new("TextLabel",p,name)
 a.Text=str
 a.AnchorPoint=mid
 a.Position=scale(x,y)
 a.Size=scale(w,h)
 a.FontFace=if big then S.big else S.body
 a.TextColor3=c or S.white
 a.TextSize=size
 if big then
  local outline=Instance.new("UIStroke",a)
  outline.Thickness=2
  outline.Color=S.black
 end
 return a
end
function U.number(p,name,x,size,c)
 return U.text(p,name,"0",x,.5,.72,1,size,c)
end
function U.pop(o,by)
 if motion().reduced then return end
 local u=o:FindFirstChildOfClass("UIScale") or Instance.new("UIScale",o)
 u.Scale=by
 U.tween(u,T.back,{Scale=1},Enum.EasingStyle.Back)
end

function U.button(p,name,action,heavy)
 local hit=U.new("TextButton",p,name)
 hit.AutoButtonColor=false
 hit.Text=""
 local lip=if heavy then Z.heavy else Z.lip
 local base=U.plate(hit,"Cap",if heavy then S.hot else S.dark,lip)
 base.Size=UDim2.new(1,8,1,-lip)
 base.Position=offset(-4,0)
 local face=base.Face
 local down,stamp=false,-1
 local function release()
  if not down then return end
  down=false
  local last=stamp
  task.delay(math.max(0,T.down-os.clock()+stamp),function()
   if stamp~=last or not face.Parent then return end
   U.tween(face,T.back,{Position=offset(0,0),Size=scale(1,1)},Enum.EasingStyle.Back)
  end)
 end
 local function press()
  if down or not hit.Interactable then return end
  down=true
  stamp=os.clock()
  U.cue("press")
  if motion().reduced then
   face.Shine.ImageTransparency=.66
   U.tween(face.Shine,T.fade,{ImageTransparency=.32})
  else
   U.tween(face,T.down,{Position=offset(1,lip+1),Size=UDim2.new(1,-2,1,-2)})
  end
 end
 hit.MouseButton1Down:Connect(press)
 hit.MouseButton1Up:Connect(release)
 hit.MouseLeave:Connect(release)
 hit.SelectionLost:Connect(release)
 hit.InputBegan:Connect(function(k) if k.KeyCode==Enum.KeyCode.ButtonA then press() end end)
 hit.Activated:Connect(function()
  if not down and os.clock()-stamp>T.back then press() end
  release()
  action()
 end)
 return hit,face
end

function U.card(p,key,index,m,action)
 local hit,face=U.button(p,key,action)
 local pic=U.icon(face,S.material[index],.57,.174,Z.picture)
 local title=U.text(face,"NameTag",key:upper(),.51,.504,1,.32,Z.label)
 local price=U.text(face,"Price",tostring(m.cost),.578,.768,.5,.32,Z.price,S.yellow)
 local coin=U.icon(face,I.coin,.32,.77,Z.price)
 local lock=U.icon(face,I.lock,.32,.77,Z.label)
 local stripe=layer(face,"Material",0)
 stripe.ImageColor3=Color3.fromHex(m.color)
 stripe.Position=UDim2.new(0,1,1,-4)
 stripe.Size=UDim2.new(1,-14,0,4)
 return function(selected,locked)
  local active=selected and not locked
  U.paint(hit.Cap,if active then S.selected else S.dark)
  stripe.Visible=not locked
  pic.ImageColor3=if locked then S.grey:Lerp(S.black,.32) else S.white
  title.TextColor3=if locked then S.grey elseif active then S.black else S.white
  price.TextColor3=if locked then S.grey elseif active then S.black else S.yellow
  lock.Visible=locked
  coin.Visible=not locked
  hit.Cap.Position=offset(-4,if active then -4 else 0)
 end,hit,pic,price
end
function U.bar(p,label)
 local b=U.plate(p,label,S.dark,3)
 U.text(b.Face,"Label",label,.51,.275,1,.5,Z.small)
 local blocks={}
 for i=1,5 do
  local f=U.new("Frame",b.Face,"Block")
  f.Size=scale(.138,.28)
  f.Position=scale(.095+(i-1)*.155,.565)
  blocks[i]=f
 end
 return b,function(n)
  for i,f in blocks do
   f.BackgroundColor3=if i<=n then S.hot[1] else S.grey
   f.BackgroundTransparency=if i<=n then 0 else .65
  end
 end
end
-- Animate only the artwork. Input stays on the stationary hit area.
function U.enter(o,delay,distance)
 local pos=o:GetAttribute("Rest") or o.Position
 if motion().reduced then
  for _,v in o:GetDescendants() do
   local prop=if v:IsA("ImageLabel") then "ImageTransparency" elseif v:IsA("TextLabel") then "TextTransparency" else nil
   if prop then
    local alpha=v:GetAttribute("Alpha") or v[prop]
    v:SetAttribute("Alpha",alpha)
    v[prop]=1
    U.tween(v,T.fade,{[prop]=alpha})
   end
  end
 else
  o:SetAttribute("Rest",pos)
  o.Position=pos+offset(10,distance or 48)
  Tween:Create(o,TweenInfo.new(T.arrive,Enum.EasingStyle.Quart,Enum.EasingDirection.Out,0,false,delay or 0),{Position=pos}):Play()
 end
end
function U.burst(face)
 if motion().reduced then U.enter(face) return end
 face.Shine.ImageTransparency=0
 U.tween(face.Shine,T.back,{ImageTransparency=.32})
 for i=-2,2 do
  local ray=U.new("Frame",face,"Burst")
  ray.Position=scale(.5+i*.15,0)
  ray.Size=offset(4,10)
  ray.Rotation=i*18
  ray.BackgroundColor3=S.yellow
  ray.BackgroundTransparency=0
  U.tween(ray,T.back,{Position=UDim2.new(.5+i*.22,0,0,-22+math.abs(i)*4),BackgroundTransparency=1})
  game.Debris:AddItem(ray,T.back)
 end
end
-- Vector stripes stay sharp even on a five pixel rail.
function U.tape(p,bottom,n)
 local tape=U.new("Frame",p,"Tape")
 tape.BackgroundColor3=S.yellow
 tape.BackgroundTransparency=0
 tape.Size=scale(.96,.104)
 tape.Position=scale(if bottom then .002 else .038,if bottom then .896 else 0)
 tape.ClipsDescendants=true
 for i=1,n*4 do
  local stripe=U.new("Frame",tape,"Stripe")
  stripe.AnchorPoint=mid
  stripe.BackgroundTransparency=0
  stripe.BackgroundColor3=S.black
  stripe.Position=scale((i-.5)/(n*4),.5)
  stripe.Size=scale(.106/n,3.4)
  stripe.Rotation=29
 end
end

function U.gearIcon(p,i)
 local sprite=U.new("Frame",p,"Picture")
 sprite.AnchorPoint=mid
 sprite.Position=scale(.1,.5)
 sprite.Size=offset(30,30)
 if i==1 then
  local badge=layer(sprite,"Tag",6)
  badge.Size=scale(1,.62)
  badge.ImageColor3=S.yellow
  U.text(badge,"Tag","ID",.5,.44,1,1,15,S.black)
 elseif i==2 then
  for j=0,2 do
   local trim=layer(sprite,"Trim",4+j*8)
   trim.Size=scale(.9,.17)
   trim.ImageColor3=if j==1 then S.white else S.green
  end
 else
  for j=1,8 do
   local ray=U.new("Frame",sprite,"Ray")
   local a=j*math.pi/4
   ray.Position=scale(.5+.34*math.sin(a),.5-.34*math.cos(a))
   ray.AnchorPoint=mid
   ray.Size=offset(4,8)
   ray.Rotation=j*45
   ray.BackgroundTransparency=0
   ray.BackgroundColor3=if j%2==1 then S.yellow else S.hot[1]
  end
 end
end

function U.tower(p,x,y,size)
 local pic=U.new("Frame",p,"Tower")
 pic.AnchorPoint=mid
 pic.Size=offset(size,size)
 pic.Position=scale(x,y)
 for j=0,2 do
  for i=0,1 do
   local post=U.new("Frame",pic,"Post")
   post.Position=scale(.22+i*.45,.13+j*.28)
   post.Size=scale(.11,.22)
   post.BackgroundColor3=S.white
   post.BackgroundTransparency=0
  end
  local deck=layer(pic,"Floor",0)
  deck.Size=scale(.8,.135)
  deck.Position=scale(.1,j*.28)
  deck.ImageColor3=S.yellow
 end
 local base=layer(pic,"Base",0)
 base.Position=scale(0,.84)
 base.Size=scale(1,.16)
 base.ImageColor3=S.yellow
end
function U.caption(...)
 local label=U.text(...)
 label.TextTruncate=Enum.TextTruncate.AtEnd
 return label
end

function U.progress(p,x,y,w,h)
 local track=layer(p,"Track",0)
 track.Position=scale(x,y)
 track.Size=scale(w,h)
 track.ImageColor3=S.grey:Lerp(S.black,.52)
 local fill=layer(track,"Fill",0)
 fill.ImageColor3=S.green
 fill.Size=scale(0,1)
 return fill
end

function U.roundButton(p,name,size)
 local b,face=U.button(p,name,function() end)
 b.AnchorPoint=mid
 b.Size=offset(size,size)
 b.Selectable=false
 b.Cap.Size=UDim2.new(1,0,1,-Z.lip)
 b.Cap.Position=offset(0,0)
 for _,v in b.Cap:GetDescendants() do
  if v:IsA("ImageLabel") then
   v.Image=""
   v.BackgroundColor3=v.ImageColor3
   v.BackgroundTransparency=v.ImageTransparency
   Instance.new("UICorner",v).CornerRadius=UDim.new(1,0)
  end
 end
 U.text(face,"Title",name:upper(),.5,.5,1,1,Z.label,S.yellow)
 return b
end
return U
