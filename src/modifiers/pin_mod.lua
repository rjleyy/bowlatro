-- Pin Modifier
-- Extends the base Modifier with pin-specific hooks.

local Class = require('lib.class')
local Modifier = require('src.modifiers.modifier')

local PinMod = Class('PinMod', Modifier)

function PinMod:init(data)
    Modifier.init(self, data)
    self.mod_type = 'pin'
end

--- Called when this pin is knocked down
function PinMod:on_knocked(pin)
    -- Override with specific behavior
end

--- Called when this pin survives a throw (stays standing)
function PinMod:on_survive(pin)
    -- Override with specific behavior
end

--- Called when this pin is hit by another pin (chain reaction)
function PinMod:on_chain_hit(pin, other_pin)
    -- Override with specific behavior
end

return PinMod
