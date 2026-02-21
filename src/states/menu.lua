-- Menu State
-- Main menu with simple text options.

local Class = require('lib.class')

local Menu = Class('Menu')

function Menu:init(game)
    self.game = game
    self.options = { 'New Run', 'Settings', 'Quit' }
    self.selected = 1
end

function Menu:enter()
    print('[Menu] Main menu entered.')
end

function Menu:update(dt)
    -- Menu is event-driven via keypressed
end

function Menu:draw(pass)
    pass:text('BOWLATRO', 0, 2.0, -3, 0.3)
    pass:text('~ A Rogue-like Bowling Game ~', 0, 1.6, -3, 0.08)

    for i, option in ipairs(self.options) do
        local prefix = (i == self.selected) and '> ' or '  '
        local y = 1.2 - (i * 0.2)
        pass:text(prefix .. option, 0, y, -3, 0.1)
    end

    pass:text('[Up/Down] Navigate  [Enter] Select', 0, -0.2, -3, 0.06)
end

function Menu:keypressed(key)
    if key == 'up' or key == 'w' then
        self.selected = math.max(1, self.selected - 1)
    elseif key == 'down' or key == 's' then
        self.selected = math.min(#self.options, self.selected + 1)
    elseif key == 'return' or key == 'space' then
        self:select_option()
    elseif key == 'escape' then
        lovr.event.quit()
    end
end

function Menu:select_option()
    local choice = self.options[self.selected]
    if choice == 'New Run' then
        self.game.states:switch('run')
    elseif choice == 'Quit' then
        lovr.event.quit()
    end
end

function Menu:exit()
    print('[Menu] Leaving menu.')
end

return Menu
