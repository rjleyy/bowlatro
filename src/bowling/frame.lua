-- Frame Scoring
-- Tracks throws within a frame, calculates base score, handles strike/spare bonuses.

local Class = require('lib.class')

local Frame = Class('Frame')

function Frame:init()
    self.throws = {} -- list of { pins_knocked }
    self.max_throws = 2
    self.total_pins = 10
    self.is_complete = false
    self.result = nil -- 'strike', 'spare', 'open', 'gutter'
    self.base_score = 0
end

function Frame:record_throw(pins_knocked)
    table.insert(self.throws, { pins = pins_knocked })

    -- Calculate running total
    local total_knocked = 0
    for _, throw in ipairs(self.throws) do
        total_knocked = total_knocked + throw.pins
    end

    -- Determine result
    if #self.throws == 1 and total_knocked >= self.total_pins then
        self.result = 'strike'
        self.is_complete = true
    elseif #self.throws >= self.max_throws then
        self.is_complete = true
        if total_knocked >= self.total_pins then
            self.result = 'spare'
        elseif total_knocked == 0 then
            self.result = 'gutter'
        else
            self.result = 'open'
        end
    end

    self.base_score = total_knocked
    return self.result
end

function Frame:get_total_pins_knocked()
    local total = 0
    for _, throw in ipairs(self.throws) do
        total = total + throw.pins
    end
    return total
end

function Frame:get_throw_count()
    return #self.throws
end

function Frame:reset()
    self.throws = {}
    self.is_complete = false
    self.result = nil
    self.base_score = 0
end

return Frame
