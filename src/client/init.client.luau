--!strict

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local TimeManager = require(ReplicatedStorage.Shared.TimeManager)

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Parent = LocalPlayer.PlayerGui

local TimeLabel = Instance.new("TextLabel")
TimeLabel.Parent = ScreenGui
TimeLabel.BackgroundTransparency = 1
TimeLabel.Position = UDim2.fromScale(0.1, 0.1)
TimeLabel.BackgroundTransparency = 1
TimeLabel.TextSize = 15

local timeManager = TimeManager.new(TimeLabel)