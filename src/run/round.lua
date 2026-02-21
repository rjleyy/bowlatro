-- Round
-- A round contains 3 frames: small, big, and boss. Each has a target score threshold.

local Class = require('lib.class')

local Round = Class('Round')

function Round:init(round_number)
    self.number = round_number or 1
    self.current_frame = 1
    self.max_frames = 3 -- small, big, boss

    -- Target scores scale with round number
    local base = 50
    self.frame_targets = {
        math.floor(base * self.number * 0.8), -- small blind
        math.floor(base * self.number * 1.2), -- big blind
        math.floor(base * self.number * 2.0), -- boss blind
    }

    self.frame_names = { 'Small Frame', 'Big Frame', 'Boss Frame' }
    self.frame_scores = { 0, 0, 0 }
    self.is_complete = false
end

function Round:get_current_frame_name()
    return self.frame_names[self.current_frame] or 'Unknown'
end

function Round:get_current_target()
    return self.frame_targets[self.current_frame] or 0
end

function Round:is_boss_frame()
    return self.current_frame == 3
end

function Round:record_frame_score(score)
    self.frame_scores[self.current_frame] = score
end

function Round:advance_frame()
    self.current_frame = self.current_frame + 1
    if self.current_frame > self.max_frames then
        self.is_complete = true
        return false
    end
    return true
end

function Round:get_total_score()
    local total = 0
    for _, score in ipairs(self.frame_scores) do
        total = total + score
    end
    return total
end

return Round
