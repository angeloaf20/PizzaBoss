--!strict

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local TimeValue = ReplicatedStorage.Shared.Time

local DayEvent: RemoteEvent = ReplicatedStorage.Events.DayEvent

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Parent = LocalPlayer.PlayerGui

local TimeLabel = Instance.new("TextLabel")
TimeLabel.Parent = ScreenGui
TimeLabel.BackgroundTransparency = 1
TimeLabel.Position = UDim2.fromScale(0.1, 0.1)
TimeLabel.BackgroundTransparency = 1
TimeLabel.TextSize = 15

local timeLabelUpdateCnx: RBXScriptConnection

DayEvent.OnClientEvent:Connect(function(started: boolean)
    print("Day started", started)

    if started then
        timeLabelUpdateCnx = RunService.Stepped:Connect(function(_, _)
            TimeLabel.Text = TimeValue.Value
        end)
    else
        TimeLabel.Text = TimeValue.Value
        timeLabelUpdateCnx:Disconnect()
    end
end)
