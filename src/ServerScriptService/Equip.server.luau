local P=require(script.Parent.Progression)
local remote=Instance.new("RemoteEvent")
remote.Name="Equip"
local nextAt={}
game.Players.PlayerRemoving:Connect(function(p) nextAt[p]=nil end)
remote.OnServerEvent:Connect(function(p,key,on)
 if type(key)~="string" or #key>16 or os.clock()<(nextAt[p] or 0) then return end
 nextAt[p]=os.clock()+1
 local profile,err=P.equip(p,key,on)
 if p.Parent then remote:FireClient(p,profile,err) end
end)
remote.Parent=game.ReplicatedStorage.FirstDrop
