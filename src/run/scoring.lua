-- Scoring
-- Score calculation — base pins × multiplier chain with modifier bonuses.

local Class = require('lib.class')

local Scoring = Class('Scoring')

function Scoring:init()
    self.base_per_pin = 10 -- base points per pin knocked down
    self.strike_mult = 3.0 -- strike multiplier
    self.spare_mult = 1.5 -- spare multiplier
end

--- Calculate score for a frame result
function Scoring:calculate(pins_knocked, result, modifiers)
    local base = pins_knocked * self.base_per_pin

    -- Apply result multiplier
    local mult = 1.0
    if result == 'strike' then
        mult = self.strike_mult
    elseif result == 'spare' then
        mult = self.spare_mult
    end

    -- Apply modifier bonuses
    local bonus = 0
    local bonus_mult = 1.0
    if modifiers then
        for _, mod in ipairs(modifiers) do
            if mod.score_bonus then
                bonus = bonus + mod.score_bonus
            end
            if mod.score_mult then
                bonus_mult = bonus_mult * mod.score_mult
            end
        end
    end

    local final_score = math.floor((base + bonus) * mult * bonus_mult)
    return final_score
end

return Scoring
