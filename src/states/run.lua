-- Run State
-- Active run loop — manages the overall run lifecycle (rounds, frames, transitions).

local Class = require('lib.class')
local RunManager = require('src.run.run_manager')

local Run = Class('Run')

function Run:init(game)
    self.game = game
    self.run_manager = nil
end

function Run:enter()
    print('[Run] Starting new run...')
    self.run_manager = RunManager(self.game)
    self.run_manager:start()

    -- Jump straight into the first bowling frame
    self.game.states:switch('bowling')
end

function Run:update(dt)
    -- The run state is mostly a coordinator;
    -- actual gameplay happens in bowling/boss/shop/reward states
end

function Run:draw(pass)
    pass:text('Run in progress...', 0, 1.5, -3, 0.15)
end

function Run:keypressed(key)
    if key == 'escape' then
        self.game.states:switch('menu')
    end
end

function Run:exit()
    print('[Run] Run ended.')
end

return Run
