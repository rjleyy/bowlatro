-- Bowling State
-- Normal bowling gameplay — throw the ball, knock down pins, score the frame.

local Class = require('lib.class')

local Bowling = Class('Bowling')

function Bowling:init(game)
    self.game = game
    self.throw_count = 0
    self.max_throws = 2
    self.pins_down = 0
    self.total_pins = 10
    self.phase = 'aiming' -- aiming | throwing | scoring
end

function Bowling:enter()
    print('[Bowling] Frame started. Aim and throw!')
    self.throw_count = 0
    self.pins_down = 0
    self.phase = 'aiming'
end

function Bowling:update(dt)
    if self.phase == 'throwing' then
        -- Future: run physics simulation, detect pin knockdowns
        -- For now, simulate a random result after a short delay
    end
end

function Bowling:draw(pass)
    -- Lane background
    pass:text('=== BOWLING FRAME ===', 0, 2.0, -3, 0.15)
    pass:text('Phase: ' .. self.phase, 0, 1.6, -3, 0.08)
    pass:text('Throw: ' .. self.throw_count .. '/' .. self.max_throws, -0.5, 1.3, -3, 0.08)
    pass:text('Pins Down: ' .. self.pins_down .. '/' .. self.total_pins, 0.5, 1.3, -3, 0.08)

    if self.phase == 'aiming' then
        pass:text('[Space] Throw Ball', 0, 0.5, -3, 0.1)
    elseif self.phase == 'scoring' then
        pass:text('Frame complete!', 0, 0.8, -3, 0.12)
        pass:text('[Enter] Continue', 0, 0.5, -3, 0.08)
    end
end

function Bowling:keypressed(key)
    if self.phase == 'aiming' and (key == 'space') then
        self:do_throw()
    elseif self.phase == 'scoring' and (key == 'return') then
        -- Transition to reward, then shop
        self.game.states:switch('reward')
    elseif key == 'escape' then
        self.game.states:switch('menu')
    end
end

function Bowling:do_throw()
    self.throw_count = self.throw_count + 1

    -- Placeholder: random pins knocked down
    local remaining = self.total_pins - self.pins_down
    local knocked = math.random(0, remaining)
    self.pins_down = self.pins_down + knocked

    print('[Bowling] Throw ' .. self.throw_count .. ': knocked down ' .. knocked .. ' pins')

    -- Check if frame is over
    if self.pins_down >= self.total_pins then
        print('[Bowling] STRIKE!')
        self.phase = 'scoring'
    elseif self.throw_count >= self.max_throws then
        if self.pins_down >= self.total_pins then
            print('[Bowling] SPARE!')
        end
        self.phase = 'scoring'
    else
        self.phase = 'aiming' -- ready for next throw
    end
end

function Bowling:exit()
    print('[Bowling] Frame ended.')
end

return Bowling
