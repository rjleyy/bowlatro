-- HUD
-- Minimal in-game HUD — score, round, frame, money. Uses LÖVR pass:text().

local Class = require('lib.class')

local HUD = Class('HUD')

function HUD:init()
    self.data = {
        score = 0,
        round = 1,
        frame = 'Small Frame',
        money = 50,
        target = 0,
    }
end

function HUD:set(key, value)
    self.data[key] = value
end

function HUD:draw(pass)
    -- Draw HUD as simple 2D-style text overlay in 3D space
    -- Position text in front of the camera at a fixed location
    local z = -1.5
    local y_top = 2.5
    local scale = 0.05

    pass:setColor(1, 1, 1)
    pass:text('Round: ' .. self.data.round, -1.2, y_top, z, scale)
    pass:text(self.data.frame, -0.5, y_top, z, scale)
    pass:text('Score: ' .. self.data.score, 0.3, y_top, z, scale)
    pass:text('$' .. self.data.money, 1.0, y_top, z, scale)

    if self.data.target > 0 then
        pass:text('Target: ' .. self.data.target, 0.3, y_top - 0.08, z, scale * 0.8)
    end
end

return HUD
