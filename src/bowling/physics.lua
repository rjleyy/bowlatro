-- Physics Interface
-- Wraps LÖVR's 3D physics for bowling — world setup, ball-pin collisions, gravity.

local Class = require('lib.class')

local Physics = Class('Physics')

function Physics:init()
    self.world = nil
    self.colliders = {} -- track all active colliders
    self.gravity = { 0, -9.81, 0 }
end

function Physics:create_world()
    -- LÖVR physics world
    self.world = lovr.physics.newWorld(
        self.gravity[1], self.gravity[2], self.gravity[3]
    )
    print('[Physics] World created.')
    return self.world
end

function Physics:add_ball_collider(ball)
    if not self.world then return end
    local collider = self.world:newBoxCollider( -- placeholder, will switch to sphere
        ball.position.x, ball.position.y, ball.position.z,
        ball.radius * 2
    )
    collider:setTag('ball')
    table.insert(self.colliders, collider)
    return collider
end

function Physics:add_pin_collider(pin)
    if not self.world then return end
    local collider = self.world:newBoxCollider(
        pin.position.x, pin.position.y, pin.position.z,
        pin.radius * 2, pin.height, pin.radius * 2
    )
    collider:setTag('pin')
    table.insert(self.colliders, collider)
    return collider
end

function Physics:add_lane_collider(lane)
    if not self.world then return end
    -- Static floor for the lane
    local collider = self.world:newBoxCollider(
        lane.position.x, lane.position.y - 0.1, lane.position.z - lane.length / 2,
        lane.width, 0.1, lane.length
    )
    collider:setKinematic(true)
    collider:setTag('lane')
    table.insert(self.colliders, collider)
    return collider
end

function Physics:update(dt)
    if self.world then
        self.world:update(dt)
    end
end

function Physics:reset()
    self.colliders = {}
    if self.world then
        self.world = nil
    end
end

return Physics
