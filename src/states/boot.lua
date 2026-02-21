-- Boot State
-- Initial loading state — loads assets, validates modules, transitions to menu.

local Class = require('lib.class')

local Boot = Class('Boot')

function Boot:init(game)
    self.game = game
    self.timer = 0
    self.load_time = 1.0 -- seconds to show boot screen
end

function Boot:enter()
    print('[Boot] Loading Bowlatro...')
    -- Future: load assets, validate modules, show loading bar
end

function Boot:update(dt)
    self.timer = self.timer + dt
    if self.timer >= self.load_time then
        self.game.states:switch('menu')
    end
end

function Boot:draw(pass)
    pass:text('Bowlatro', 0, 1.5, -3, 0.3)
    pass:text('Loading...', 0, 1.0, -3, 0.1)
end

function Boot:exit()
    print('[Boot] Loading complete.')
end

return Boot
