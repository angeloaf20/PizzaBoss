--!strict

local TweenService = game:GetService("TweenService")

local Door = {}
Door.__index = Door

export type Door = typeof(setmetatable({} :: {
    model: Model,
    isOpen: boolean,
    isTweening: boolean,
    proximityPrompt: ProximityPrompt,
}, Door))

function Door.new(model: Model): Door
    local self = {}
    self.model = model
    self.isOpen = false
    self.isTweening = false
    self.proximityPrompt = Instance.new("ProximityPrompt")
    self.proximityPrompt.Parent = model.PrimaryPart

    if model:GetAttribute("ActionText") ~= nil then
        self.proximityPrompt.ActionText = model:GetAttribute("ActionText") :: string
    end

    self.proximityPrompt.RequiresLineOfSight = false
    self.proximityPrompt.MaxActivationDistance = 10
    return setmetatable(self, Door)
end

function Door.Init(self: Door)
    self.proximityPrompt.Triggered:Connect(function(playerWhoTriggered: Player)
        if self.isTweening then return end

        self.isTweening = true

        if self.isOpen then
            self.proximityPrompt.ActionText = "Open"
            self.isOpen = false
        else
            self.isOpen = true
            self.proximityPrompt.ActionText = "Close"
         end

        print("Door triggered")

        local tweenInfo = TweenInfo.new(1)

        local rot = self.model:GetAttribute("Rotation") :: number
        if self.isOpen then
            rot *= -1
        end

        local tweenGoal: { CFrame: CFrame }
        if self.model.PrimaryPart ~= nil then
            tweenGoal  = {
                CFrame = self.model.PrimaryPart.CFrame * CFrame.Angles(0, math.rad(rot), 0)
            }
        end
        
        local tween = TweenService:Create(self.model.PrimaryPart, tweenInfo, tweenGoal)
        tween:Play()

        tween.Completed:Connect(function(_)
            self.isTweening = false
        end)

    end)
end

function Door:Open()
end

return Door
