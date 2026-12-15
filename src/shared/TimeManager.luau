--!strict
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local DayEvent: RemoteEvent = ReplicatedStorage.Events.DayEvent
local TimeValue: StringValue = ReplicatedStorage.Shared.Time

local MINUTES_PER_DAY: number = 10
local START_TIME: number = 8
local END_TIME: number = 24

local TimeManager = {}
TimeManager.__index = TimeManager

export type TimeManager = typeof(setmetatable({} :: {
    accum: number,
    heartbeatCnx: RBXScriptConnection?,
}, TimeManager))

function TimeManager.new(): TimeManager
    local self = {}
    self.accum = START_TIME / 24
    self.heartbeatCnx = nil
    return setmetatable(self, TimeManager)
end

function TimeManager.Start(self: TimeManager)
    self.heartbeatCnx = RunService.Stepped:Connect(function(_, deltaTime: number)
        self.accum += deltaTime / (MINUTES_PER_DAY * 60)

        TimeValue.Value = self:GetTime()
        TimeValue:SetAttribute("Hour", (24 * self.accum) % 24)
        TimeValue:SetAttribute("Minute", (24 * 60 * self.accum) % 60)

        if self:IsDayOver() then
            if self.heartbeatCnx ~= nil then
                self.heartbeatCnx:Disconnect()
                DayEvent:FireAllClients(false)
            end
        end
    end)
end

function TimeManager:Reset()
    self.accum = START_TIME / 24
end

function TimeManager:IsDayOver(): boolean
    return self.accum >= (END_TIME / 24)
end

function TimeManager:GetTime(): string
    -- How to read this formatted string: %02d:%02d
    -- %02d -> `d` is the integer format, and `02` means to left pad with two zeroes
    -- `:` is just the regular clock thing like 12:02pm
    -- Put it all together and `%02d:%02d` just prints the time in the format of 00:00
    return string.format("%02d:%02d", (24 * self.accum) % 24, (24 * 60 * self.accum) % 60)
end

return TimeManager