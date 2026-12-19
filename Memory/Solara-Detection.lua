-- made by @n0thingsnew on discord
-- https://devforum.roblox.com/t/solara-injection-detection-using-stats/5004789

repeat task.wait() until game:IsLoaded()

local Stats = game:GetService("Stats")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local Old = Stats.InstanceCount
local HelloDescendantsHowMuch = 0

game.DescendantAdded:Connect(function()
	HelloDescendantsHowMuch += 1
end)

while task.wait() do 
	local New = Stats.InstanceCount
	local Result = New - Old
	
	if Result == 1 and HelloDescendantsHowMuch == 0 then	
		task.delay(1.5, function()
			if Stats.InstanceCount == New then
				LocalPlayer:Kick("Solara on top!!!!")
			end
		end)
	end
	
	Old = New  
	HelloDescendantsHowMuch = 0
end
