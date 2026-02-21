-- Ball
-- 3D bowling ball entity — position, velocity, spin, weight, attached modifiers.

local Class = require('lib.class')

local Ball = Class('Ball')

function Ball:init()
    self.position     = { x = 0, y = 0.11, z = 0 } -- slightly above lane
    self.velocity     = { x = 0, y = 0, z = 0 }
    self.spin         = { x = 0, y = 0, z = 0 }

    self.weight       = 12 -- pounds (6-16 range)
    self.radius       = 0.11 -- ~4.3 inches

    self.modifiers    = {} -- attached ball mods
    self.is_thrown    = false
    self.is_in_gutter = false

    -- Visual
    self.color        = { 0.8, 0.1, 0.1 } -- red
end

function Ball:throw(direction, power)
    self.is_thrown = true
    self.velocity.x = direction.x * power
    self.velocity.y = 0
    self.velocity.z = direction.z * power
    print('[Ball] Thrown with power: ' .. power)
end

function Ball:update(dt)
    if self.is_thrown then
        self.position.x = self.position.x + self.velocity.x * dt
        self.position.y = self.position.y + self.velocity.y * dt
        self.position.z = self.position.z + self.velocity.z * dt

        -- Simple gravity
        self.velocity.y = self.velocity.y - 9.81 * dt
        if self.position.y < self.radius then
            self.position.y = self.radius
            self.velocity.y = 0
        end
    end
end

function Ball:draw(pass)
    pass:setColor(self.color[1], self.color[2], self.color[3])
    pass:sphere(self.position.x, self.position.y, self.position.z, self.radius)
    pass:setColor(1, 1, 1)
end

function Ball:reset()
    self.position = { x = 0, y = self.radius, z = 0 }
    self.velocity = { x = 0, y = 0, z = 0 }
    self.spin = { x = 0, y = 0, z = 0 }
    self.is_thrown = false
    self.is_in_gutter = false
end

function Ball:add_modifier(mod)
    table.insert(self.modifiers, mod)
end

return Ball
