--!strict

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CollectionService = game:GetService("CollectionService")
local Components = ReplicatedStorage.Shared.Components

local ComponentManager = {}
ComponentManager.__index = ComponentManager

export type ComponentManager = typeof(setmetatable({} :: {
    ParlorModel: Model
}, ComponentManager))

function ComponentManager.new(parlor: Model): ComponentManager
    local self = {}
    self.ParlorModel = parlor
    return setmetatable(self, ComponentManager)
end

function ComponentManager.Init(self: ComponentManager)
    local kitchen: Model = self.ParlorModel:FindFirstChild("Kitchen") :: Model
    for _, item in ipairs(kitchen:GetDescendants()) do
        self:CreateAllComponents(item)
    end
end

function ComponentManager:CreateComponent(compScript: ModuleScript, instance)
    local req: (ModuleScript) -> any = require
    local module = req(compScript)
    local newComponent = module.new(instance)
    newComponent:Init()
end

function ComponentManager:CreateAllComponents(instance)
    for _, tag in ipairs(CollectionService:GetTags(instance)) do
        local compScript = Components:FindFirstChild(tag)
        if compScript then
            self:CreateComponent(compScript, instance)
        end
    end
end

return ComponentManager