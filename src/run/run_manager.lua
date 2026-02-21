-- Run Manager
-- Manages the overall run lifecycle — start, advance rounds, check win/loss, end.

local Class = require('lib.class')
local Round = require('src.run.round')
local Economy = require('src.run.economy')

local RunManager = Class('RunManager')

RunManager.MAX_ROUNDS = 8 -- Similar to Balatro's 8 antes

function RunManager:init(game)
    self.game = game
    self.current_round = 0
    self.rounds = {}
    self.total_score = 0
    self.economy = Economy()
    self.is_active = false
end

function RunManager:start()
    self.current_round = 1
    self.total_score = 0
    self.economy:reset()
    self.is_active = true

    -- Generate round progression
    self.rounds = {}
    for i = 1, RunManager.MAX_ROUNDS do
        table.insert(self.rounds, Round(i))
    end

    print('[RunManager] New run started. ' .. RunManager.MAX_ROUNDS .. ' rounds to go.')
end

function RunManager:get_current_round()
    return self.rounds[self.current_round]
end

function RunManager:advance_round()
    self.current_round = self.current_round + 1
    if self.current_round > RunManager.MAX_ROUNDS then
        self:win()
        return false
    end
    print('[RunManager] Advanced to round ' .. self.current_round)
    return true
end

function RunManager:add_score(score)
    self.total_score = self.total_score + score
end

function RunManager:check_loss(round_score, target_score)
    return round_score < target_score
end

function RunManager:win()
    self.is_active = false
    print('[RunManager] YOU WIN! Final score: ' .. self.total_score)
end

function RunManager:lose()
    self.is_active = false
    print('[RunManager] Run failed. Final score: ' .. self.total_score)
end

return RunManager
