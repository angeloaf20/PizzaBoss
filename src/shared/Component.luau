--!strict

local CollectionService = game:GetService("CollectionService")
local Components = shared.Components

local ComponentManager = {}
ComponentManager.__index = ComponentManager

type ComponentManagerData = {
    ParlorModel: Model
}

export type ComponentManager = typeof(setmetatable({} :: ComponentManagerData, ComponentManager))

function ComponentManager.new(parlor: Model): ComponentManager
    local self = {}
    self.ParlorModel = parlor

    return setmetatable(self, ComponentManager)
end

function ComponentManager:CreateComponent(compScript: ModuleScript, instance: Instance)
    local req: (ModuleScript) -> any = require
    local module = req(compScript)
    local newComponent = module.new(self, instance)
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