-- State Manager
-- Stack-based state machine. States implement: enter(), exit(), update(dt), draw(pass), keypressed(key)

local Class = require('lib.class')

local StateManager = Class('StateManager')

function StateManager:init(game)
    self.game = game
    self.states = {} -- registered state constructors/tables
    self.stack = {}  -- active state stack
    self.current = nil -- current state instance
end

--- Register a state class/table under a name
function StateManager:register(name, stateClass)
    self.states[name] = stateClass
end

--- Switch to a state (replaces the current state)
function StateManager:switch(name, ...)
    if self.current and self.current.exit then
        self.current:exit()
    end

    local stateClass = self.states[name]
    if not stateClass then
        error('[StateManager] Unknown state: ' .. tostring(name))
    end

    self.current = stateClass(self.game)
    self.stack = { self.current }

    if self.current.enter then
        self.current:enter(...)
    end

    print('[StateManager] Switched to: ' .. name)
end

--- Push a state onto the stack (pause current)
function StateManager:push(name, ...)
    local stateClass = self.states[name]
    if not stateClass then
        error('[StateManager] Unknown state: ' .. tostring(name))
    end

    local newState = stateClass(self.game)
    table.insert(self.stack, newState)
    self.current = newState

    if self.current.enter then
        self.current:enter(...)
    end
end

--- Pop the top state off the stack (resume previous)
function StateManager:pop()
    if #self.stack <= 1 then
        print('[StateManager] Cannot pop the last state')
        return
    end

    if self.current and self.current.exit then
        self.current:exit()
    end

    table.remove(self.stack)
    self.current = self.stack[#self.stack]
end

function StateManager:update(dt)
    if self.current and self.current.update then
        self.current:update(dt)
    end
end

function StateManager:draw(pass)
    if self.current and self.current.draw then
        self.current:draw(pass)
    end
end

function StateManager:keypressed(key)
    if self.current and self.current.keypressed then
        self.current:keypressed(key)
    end
end

return StateManager
