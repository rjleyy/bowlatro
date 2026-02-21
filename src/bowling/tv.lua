-- TV Animation System
-- A retro bowling-alley TV that plays kitchy animations based on throw results.
-- Displays above the lane. Maps results to animation sequences.

local Class = require('lib.class')

local TV = Class('TV')

-- Animation definitions — result name to display data
TV.ANIMATIONS = {
    strike = {
        text = '*** STRIKE! ***',
        emoji = 'X',
        color = { 1, 0.84, 0 }, -- gold
        duration = 2.0,
        messages = { 'AMAZING!', 'PERFECT!', 'BOWLED OVER!', 'ON FIRE!' },
    },
    spare = {
        text = '/ SPARE! /',
        emoji = '/',
        color = { 0.2, 0.8, 0.2 }, -- green
        duration = 1.5,
        messages = { 'NICE SAVE!', 'CLUTCH!', 'CLEAN UP!' },
    },
    gutter = {
        text = '... gutter ...',
        emoji = '-',
        color = { 0.5, 0.5, 0.5 }, -- grey
        duration = 1.5,
        messages = { 'OOPS!', 'WHOOPSIE!', 'THE GUTTER SAYS HI', 'BETTER LUCK NEXT TIME' },
    },
    open = {
        text = 'Open Frame',
        emoji = 'O',
        color = { 0.6, 0.6, 0.9 }, -- light blue
        duration = 1.0,
        messages = { 'NOT BAD', 'KEEP GOING', 'ROOM TO IMPROVE' },
    },
    split = {
        text = '!! SPLIT !!',
        emoji = 'S',
        color = { 0.9, 0.3, 0.1 }, -- orange
        duration = 1.5,
        messages = { 'YIKES!', 'TOUGH BREAK!', 'GOOD LUCK...' },
    },
}

function TV:init()
    self.active = false
    self.current_anim = nil
    self.timer = 0
    self.message = ''
    -- TV position (above the pins, facing the player)
    self.position = { x = 0, y = 3.0, z = -15.0 }
    self.size = { width = 2.0, height = 1.2 }
end

--- Trigger a TV animation for a result type
function TV:play(result_type)
    local anim = TV.ANIMATIONS[result_type]
    if not anim then
        print('[TV] Unknown result type: ' .. tostring(result_type))
        return
    end

    self.active = true
    self.current_anim = anim
    self.timer = 0
    -- Pick a random kitchy message
    self.message = anim.messages[math.random(#anim.messages)]
    print('[TV] Playing: ' .. result_type .. ' — ' .. self.message)
end

function TV:update(dt)
    if not self.active then return end

    self.timer = self.timer + dt
    if self.timer >= self.current_anim.duration then
        self.active = false
        self.current_anim = nil
    end
end

function TV:draw(pass)
    local x, y, z = self.position.x, self.position.y, self.position.z
    local w, h = self.size.width, self.size.height

    -- TV frame (dark box)
    pass:setColor(0.1, 0.1, 0.15)
    pass:box(x, y, z, w + 0.15, h + 0.15, 0.1)

    if self.active and self.current_anim then
        -- TV screen with animation color
        local c = self.current_anim.color
        -- Flicker effect
        local flicker = 0.9 + 0.1 * math.sin(self.timer * 15)
        pass:setColor(c[1] * flicker, c[2] * flicker, c[3] * flicker)
        pass:box(x, y, z + 0.06, w, h, 0.01)

        -- Text
        pass:setColor(0, 0, 0)
        pass:text(self.current_anim.text, x, y + 0.15, z + 0.08, 0.12)
        pass:text(self.message, x, y - 0.15, z + 0.08, 0.08)
    else
        -- TV screen off / idle
        pass:setColor(0.15, 0.15, 0.2)
        pass:box(x, y, z + 0.06, w, h, 0.01)
        pass:setColor(0.3, 0.3, 0.35)
        pass:text('BOWLATRO TV', x, y, z + 0.08, 0.08)
    end

    pass:setColor(1, 1, 1)
end

function TV:is_playing()
    return self.active
end

return TV
