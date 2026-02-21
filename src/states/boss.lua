-- Boss State
-- Boss frame — special challenge frame with unique rules and modifiers.

local Class = require('lib.class')

local Boss = Class('Boss')

function Boss:init(game)
    self.game = game
    self.boss_name = 'The Kingpin'
    self.boss_effect = 'All pins are worth 0 unless you get a strike'
    self.throw_count = 0
    self.max_throws = 2
    self.pins_down = 0
    self.total_pins = 10
    self.phase = 'intro' -- intro | aiming | throwing | scoring
    self.intro_timer = 0
end

function Boss:enter()
    print('[Boss] Boss Frame: ' .. self.boss_name)
    self.phase = 'intro'
    self.intro_timer = 0
    self.throw_count = 0
    self.pins_down = 0
end

function Boss:update(dt)
    if self.phase == 'intro' then
        self.intro_timer = self.intro_timer + dt
        if self.intro_timer >= 2.0 then
            self.phase = 'aiming'
        end
    end
end

function Boss:draw(pass)
    if self.phase == 'intro' then
        pass:text('!!! BOSS FRAME !!!', 0, 2.0, -3, 0.2)
        pass:text(self.boss_name, 0, 1.5, -3, 0.15)
        pass:text(self.boss_effect, 0, 1.0, -3, 0.07)
    else
        pass:text('BOSS: ' .. self.boss_name, 0, 2.2, -3, 0.12)
        pass:text('Effect: ' .. self.boss_effect, 0, 1.9, -3, 0.05)
        pass:text('Phase: ' .. self.phase, 0, 1.6, -3, 0.08)
        pass:text('Throw: ' .. self.throw_count .. '/' .. self.max_throws, -0.5, 1.3, -3, 0.08)
        pass:text('Pins Down: ' .. self.pins_down .. '/' .. self.total_pins, 0.5, 1.3, -3, 0.08)

        if self.phase == 'aiming' then
            pass:text('[Space] Throw Ball', 0, 0.5, -3, 0.1)
        elseif self.phase == 'scoring' then
            pass:text('Boss Frame complete!', 0, 0.8, -3, 0.12)
            pass:text('[Enter] Continue', 0, 0.5, -3, 0.08)
        end
    end
end

function Boss:keypressed(key)
    if self.phase == 'intro' then
        -- Skip intro
        self.phase = 'aiming'
    elseif self.phase == 'aiming' and key == 'space' then
        self:do_throw()
    elseif self.phase == 'scoring' and key == 'return' then
        self.game.states:switch('reward')
    elseif key == 'escape' then
        self.game.states:switch('menu')
    end
end

function Boss:do_throw()
    self.throw_count = self.throw_count + 1
    local remaining = self.total_pins - self.pins_down
    local knocked = math.random(0, remaining)
    self.pins_down = self.pins_down + knocked

    print('[Boss] Throw ' .. self.throw_count .. ': knocked down ' .. knocked .. ' pins')

    if self.pins_down >= self.total_pins or self.throw_count >= self.max_throws then
        self.phase = 'scoring'
    end
end

function Boss:exit()
    print('[Boss] Boss frame ended.')
end

return Boss
