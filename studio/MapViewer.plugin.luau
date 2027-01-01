-- Local plugin. MapViewer is a sibling ModuleScript.
local viewer=require(script.Parent.MapViewer)
local toolbar=plugin:CreateToolbar("Drop Anything")
local toggle=toolbar:CreateButton("DA150","Open the offline map viewer","","Map Viewer")
toggle.ClickableWhenViewportHidden=true
local dock=plugin:CreateDockWidgetPluginGuiAsync("DropAnythingViewer150",
 DockWidgetPluginGuiInfo.new(Enum.InitialDockState.Left,false,true,226,530,190,280))
dock.Title="Map Viewer"
local rgb=Color3.fromRGB
local list=Instance.new("ScrollingFrame",dock)
list.Size=UDim2.fromScale(1,1) list.CanvasSize=UDim2.new()
list.AutomaticCanvasSize=Enum.AutomaticSize.Y list.ScrollBarThickness=4
list.BackgroundColor3=rgb(16,26,45) list.BorderSizePixel=0
local layout=Instance.new("UIListLayout",list)
layout.HorizontalAlignment=Enum.HorizontalAlignment.Center
layout.SortOrder=Enum.SortOrder.LayoutOrder layout.Padding=UDim.new(0,5)
local function row(label,click)
 local b=Instance.new(if click then "TextButton" else "TextLabel")
 b.Name=label b.Text=label b.Size=UDim2.new(1,-16,0,34)
 b.BackgroundColor3=rgb(40,61,92) b.BackgroundTransparency=if click then 0 else 1
 b.TextColor3=rgb(238,245,255) b.Font=Enum.Font.GothamBold b.TextSize=13
 b.LayoutOrder=#list:GetChildren() b.Parent=list
 Instance.new("UICorner",b).CornerRadius=UDim.new(0,7)
 if click then b.Activated:Connect(click) end
 return b
end
local function draw()
 for _,b in list:GetChildren() do if b:IsA("GuiObject") then b:Destroy() end end
 local d=viewer.data()
 if not d then row("Viewer file only") return end
 row(d:GetAttribute("Date").."   /   v"..d:GetAttribute("Version"))
 local status=row("Choose a map")
 status.TextColor3=rgb(102,231,215)
 local compare
 local function button(label,id)
  return row(label,function()
   if not viewer.data() then draw() return end
   local ok,result=pcall(viewer.open,id or label)
   status.Text=if ok then result else "Check Output"
   if not ok then warn(result) end
   local worlds=workspace:FindFirstChild("ViewerWorlds")
   compare.Visible=worlds~=nil and worlds:GetAttribute("Selected")=="Harbour"
    and d["HARBOUR BEFORE"]:GetAttribute("Baseline")~=d:GetAttribute("Version")
  end)
 end
 local all=button("ALL MAPS")
 all.BackgroundColor3=rgb(255,202,66) all.TextColor3=rgb(17,30,52)
 for _,m in require(game.ReplicatedStorage.FirstDrop.Maps) do button(m.name,m.id) end
 compare=button("BEFORE / AFTER") compare.Visible=false
 for _,label in {"BUILD","CROWD","WIDE"} do button(label).BackgroundColor3=rgb(19,103,115) end
 button("REBUILD")
end
toggle.Click:Connect(function() dock.Enabled=not dock.Enabled end)
dock:GetPropertyChangedSignal("Enabled"):Connect(function() toggle:SetActive(dock.Enabled) end)
workspace:GetAttributeChangedSignal("DropAnythingViewer"):Connect(function()
 draw() dock.Enabled=viewer.data()~=nil
end)
draw()
dock.Enabled=viewer.data()~=nil
