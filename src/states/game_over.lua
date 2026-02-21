-- Game Over State
-- Run-over screen — displays final score and option to try again.

local Class = require('lib.class')

local GameOver = Class('GameOver')

function GameOver:init(game)
    self.game = game
    self.final_score = 0
    self.rounds_completed = 0
end

function GameOver:enter()
    -- Placeholder final stats
    self.final_score = math.random(200, 1000)
    self.rounds_completed = math.random(1, 8)
    print('[GameOver] Run ended. Final score: ' .. self.final_score)
end

function GameOver:update(dt)
end

function GameOver:draw(pass)
    pass:text('GAME OVER', 0, 2.0, -3, 0.25)
    pass:text('Final Score: ' .. self.final_score, 0, 1.4, -3, 0.12)
    pass:text('Rounds Completed: ' .. self.rounds_completed, 0, 1.1, -3, 0.08)
    pass:text('[Enter] Try Again', 0, 0.5, -3, 0.1)
    pass:text('[Esc] Main Menu', 0, 0.2, -3, 0.07)
end

function GameOver:keypressed(key)
    if key == 'return' or key == 'space' then
        self.game.states:switch('run')
    elseif key == 'escape' then
        self.game.states:switch('menu')
    end
end

function GameOver:exit()
end

return GameOver
