-- Pin Layout
-- Generates pin formations — standard 10-pin triangle and special boss layouts.

local Class = require('lib.class')
local Pin = require('src.bowling.pin')

local PinLayout = Class('PinLayout')

-- Standard 10-pin spacing
PinLayout.PIN_SPACING = 0.305 -- ~12 inches between pin centers

function PinLayout:init()
    self.pins = {}
end

--- Generate standard 10-pin triangle layout
function PinLayout:standard(center_x, center_y, center_z)
    self.pins = {}
    local spacing = PinLayout.PIN_SPACING
    local id = 1

    -- 4 rows: 1, 2, 3, 4 pins
    local rows = {
        { 0 },
        { -spacing / 2,   spacing / 2 },
        { -spacing,       0,            spacing },
        { -spacing * 1.5, -spacing / 2, spacing / 2, spacing * 1.5 },
    }

    for row_i, row in ipairs(rows) do
        for _, offset_x in ipairs(row) do
            local x = center_x + offset_x
            local z = center_z - (row_i - 1) * spacing * 0.866 -- equilateral triangle depth
            local pin = Pin(x, center_y, z, id)
            table.insert(self.pins, pin)
            id = id + 1
        end
    end

    return self.pins
end

--- Generate a boss layout (example: diamond formation)
function PinLayout:boss_diamond(center_x, center_y, center_z)
    self.pins = {}
    local spacing = PinLayout.PIN_SPACING
    local id = 1

    local rows = {
        { 0 },
        { -spacing,       spacing },
        { -spacing * 1.5, 0,      spacing * 1.5 },
        { -spacing,       spacing },
        { 0 },
    }

    for row_i, row in ipairs(rows) do
        for _, offset_x in ipairs(row) do
            local x = center_x + offset_x
            local z = center_z - (row_i - 1) * spacing * 0.866
            local pin = Pin(x, center_y, z, id)
            table.insert(self.pins, pin)
            id = id + 1
        end
    end

    return self.pins
end

function PinLayout:get_standing_count()
    local count = 0
    for _, pin in ipairs(self.pins) do
        if pin.is_standing then count = count + 1 end
    end
    return count
end

function PinLayout:get_knocked_count()
    return #self.pins - self:get_standing_count()
end

function PinLayout:draw(pass)
    for _, pin in ipairs(self.pins) do
        pin:draw(pass)
    end
end

function PinLayout:reset_all()
    for _, pin in ipairs(self.pins) do
        pin:reset()
    end
end

return PinLayout
