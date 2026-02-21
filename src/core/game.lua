-- Core Game Controller
-- Top-level orchestrator: owns the state manager, event bus, and delegates all callbacks.

local Class = require('lib.class')
local StateManager = require('src.core.state_manager')
local Event = require('src.core.event')
local Input = require('src.core.input')

local Game = Class('Game')

function Game:init()
    self.event = Event()
    self.input = Input()
    self.states = StateManager(self)

    -- Register all states
    self.states:register('boot', require('src.states.boot'))
    self.states:register('menu', require('src.states.menu'))
    self.states:register('run', require('src.states.run'))
    self.states:register('bowling', require('src.states.bowling'))
    self.states:register('boss', require('src.states.boss'))
    self.states:register('shop', require('src.states.shop'))
    self.states:register('reward', require('src.states.reward'))
    self.states:register('game_over', require('src.states.game_over'))

    -- Start with the boot state
    self.states:switch('boot')

    print('[Bowlatro] Game initialised.')
end

function Game:update(dt)
    self.states:update(dt)
end

function Game:draw(pass)
    self.states:draw(pass)
end

function Game:keypressed(key)
    self.states:keypressed(key)
end

return Game
