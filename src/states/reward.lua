-- Reward State
-- Post-frame reward screen — shows frame results and earned rewards.

local Class = require('lib.class')

local Reward = Class('Reward')

function Reward:init(game)
    self.game = game
    self.score = 0
    self.money_earned = 0
end

function Reward:enter()
    -- Placeholder scoring
    self.score = math.random(30, 120)
    self.money_earned = math.floor(self.score / 10) * 5
    print('[Reward] Frame score: ' .. self.score .. ', earned $' .. self.money_earned)
end

function Reward:update(dt)
    -- Reward screen is static
end

function Reward:draw(pass)
    pass:text('=== FRAME RESULTS ===', 0, 2.0, -3, 0.15)
    pass:text('Score: ' .. self.score, 0, 1.5, -3, 0.12)
    pass:text('Money Earned: $' .. self.money_earned, 0, 1.2, -3, 0.1)
    pass:text('[Enter] Go to Shop', 0, 0.5, -3, 0.08)
end

function Reward:keypressed(key)
    if key == 'return' or key == 'space' then
        self.game.states:switch('shop')
    elseif key == 'escape' then
        self.game.states:switch('menu')
    end
end

function Reward:exit()
    print('[Reward] Leaving rewards.')
end

return Reward
