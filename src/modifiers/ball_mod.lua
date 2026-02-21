-- Ball Modifier
-- Extends the base Modifier with ball-specific hooks.

local Class = require('lib.class')
local Modifier = require('src.modifiers.modifier')

local BallMod = Class('BallMod', Modifier)

function BallMod:init(data)
    Modifier.init(self, data)
    self.mod_type = 'ball'
end

--- Called when the ball is thrown
function BallMod:on_throw(ball, direction, power)
    -- Override with specific behavior
end

--- Called when the ball hits a pin
function BallMod:on_hit_pin(ball, pin)
    -- Override with specific behavior
end

--- Called when the ball enters the gutter
function BallMod:on_gutter(ball)
    -- Override with specific behavior
end

return BallMod
