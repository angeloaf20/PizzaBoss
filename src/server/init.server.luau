--!strict

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TimeManager = require(ReplicatedStorage.Shared.TimeManager).new()
local DayEvent: RemoteEvent = ReplicatedStorage.Events.DayEvent
local Players = game:GetService("Players")
local ParlorBase = ReplicatedStorage.ParlorBase
local ComponentManager = require(ReplicatedStorage.Shared.ComponentManager)
local ParlorSpawns = game.Workspace:FindFirstChild("ParlorSpawns")
local SavedSpawns = {}
local ComponentManagers = {}

TimeManager:Start()

Players.PlayerAdded:Connect(function(player: Player)
	DayEvent:FireClient(player, true)

	local clonedParlor: Model = ParlorBase:Clone()

	for _, spawn:Part in ipairs(ParlorSpawns:GetChildren()) do
		if #spawn:GetChildren() == 0 then
			clonedParlor:PivotTo(spawn.CFrame)
			clonedParlor.Parent = spawn
			SavedSpawns[player.UserId] = clonedParlor
			local compMan = ComponentManager.new(clonedParlor)
			compMan:Init()
			ComponentManagers[#ComponentManagers+1] = compMan
			break
		end
	end
end)

