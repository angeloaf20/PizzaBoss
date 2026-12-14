--!strict
local RunService = game:GetService("RunService")

local MINUTES_PER_DAY = 1

local START_TIME = 8
local END_TIME = 24

local TimeManager = {}
TimeManager.__index = TimeManager

type TimeManagerData = {
    accum: number,
    heartbeatCnx: RBXScriptConnection?,
    textLabel: TextLabel
}

export type TimeManager = typeof(setmetatable({} :: TimeManagerData, TimeManager))

function TimeManager.new(label: TextLabel): TimeManager
    local self = {}
    self.accum = START_TIME / 24
    self.textLabel = label

    return setmetatable(self, TimeManager)
end

function TimeManager:Start()
    self.heartbeatCnx = RunService.Stepped:Connect(function(_, deltaTime: number)
        self.accum = (self.accum :: number) / (MINUTES_PER_DAY * 60)
        self.textLabel.Text = self:GetTime()

        if self:IsDayActive() == false then
            print("time to stop!")
            self.heartbeatCnx:Disconnect()
        end
    end)
end

function TimeManager:Reset()
    self.accum = START_TIME / 24
end

function TimeManager:IsDayActive(): boolean
    return self.accum == (END_TIME / 24)
end

function TimeManager:GetTime(): string
    return string.format("%02d:%02d", (24 * self.accum) % 24, (24 * 60 * self.accum) % 60)
end

return TimeManager