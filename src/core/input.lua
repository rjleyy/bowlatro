-- Input Abstraction
-- Maps raw keys and mouse input to named game actions.

local Class = require('lib.class')

local Input = Class('Input')

function Input:init()
    -- Action bindings: action_name -> { keys }
    self.bindings = {
        confirm = { 'return', 'space' },
        cancel  = { 'escape' },
        up      = { 'up', 'w' },
        down    = { 'down', 's' },
        left    = { 'left', 'a' },
        right   = { 'right', 'd' },
        throw   = { 'space' },
        debug   = { 'f1' },
    }
end

--- Check if a key corresponds to a named action
function Input:is_action(key, action)
    local keys = self.bindings[action]
    if keys then
        for _, k in ipairs(keys) do
            if k == key then return true end
        end
    end
    return false
end

--- Rebind an action to new keys
function Input:bind(action, keys)
    self.bindings[action] = keys
end

return Input
