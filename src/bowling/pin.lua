-- Pin
-- Single bowling pin — 3D position, standing/fallen state, point value, modifiers.

local Class = require('lib.class')

local Pin = Class('Pin')

Pin.DEFAULT_HEIGHT = 0.381 -- ~15 inches
Pin.DEFAULT_RADIUS = 0.06  -- ~2.4 inches at widest

function Pin:init(x, y, z, id)
    self.id = id or 0
    self.position = { x = x or 0, y = y or Pin.DEFAULT_HEIGHT / 2, z = z or 0 }
    self.height = Pin.DEFAULT_HEIGHT
    self.radius = Pin.DEFAULT_RADIUS

    self.is_standing = true
    self.point_value = 1 -- base value, modifiers can change this
    self.modifiers = {}
end

function Pin:knock_down()
    self.is_standing = false
    -- Trigger modifier hooks
    for _, mod in ipairs(self.modifiers) do
        if mod.on_knocked then
            mod:on_knocked(self)
        end
    end
end

function Pin:draw(pass)
    if self.is_standing then
        pass:setColor(0.95, 0.95, 0.95) -- white
        -- Draw pin as a cylinder
        pass:cylinder(
            self.position.x, self.position.y, self.position.z,
            self.radius, self.height,
            0, 1, 0, 0 -- upright orientation
        )
        -- Red stripe
        pass:setColor(0.8, 0.1, 0.1)
        pass:cylinder(
            self.position.x, self.position.y + self.height * 0.2, self.position.z,
            self.radius + 0.002, self.height * 0.1,
            0, 1, 0, 0
        )
        pass:setColor(1, 1, 1)
    end
end

function Pin:reset()
    self.is_standing = true
end

function Pin:add_modifier(mod)
    table.insert(self.modifiers, mod)
end

return Pin
