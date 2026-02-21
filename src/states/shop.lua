-- Shop State
-- Pro Shop — buy ball mods, pin mods, and other upgrades between frames.

local Class = require('lib.class')

local Shop = Class('Shop')

function Shop:init(game)
    self.game = game
    self.money = 100 -- placeholder starting cash
    self.items = {}
    self.selected = 1
end

function Shop:enter()
    print('[Shop] Welcome to the Pro Shop!')
    -- Generate placeholder shop inventory
    self.items = {
        { name = 'Heavy Ball', cost = 30, description = '+2 pin damage' },
        { name = 'Curve Shot', cost = 50, description = 'Ball curves toward center' },
        { name = 'Golden Pin', cost = 40, description = 'One pin is worth 3x' },
        { name = 'Skip',       cost = 0,  description = 'Leave the shop' },
    }
    self.selected = 1
end

function Shop:update(dt)
    -- Shop is event-driven
end

function Shop:draw(pass)
    pass:text('=== PRO SHOP ===', 0, 2.0, -3, 0.15)
    pass:text('Money: $' .. self.money, 0, 1.7, -3, 0.08)

    for i, item in ipairs(self.items) do
        local prefix = (i == self.selected) and '> ' or '  '
        local y = 1.3 - (i * 0.2)
        local cost_str = item.cost > 0 and (' ($' .. item.cost .. ')') or ''
        pass:text(prefix .. item.name .. cost_str, -0.5, y, -3, 0.08)
        pass:text(item.description, 0.5, y, -3, 0.06)
    end

    pass:text('[Up/Down] Browse  [Enter] Buy  [Esc] Leave', 0, -0.2, -3, 0.06)
end

function Shop:keypressed(key)
    if key == 'up' or key == 'w' then
        self.selected = math.max(1, self.selected - 1)
    elseif key == 'down' or key == 's' then
        self.selected = math.min(#self.items, self.selected + 1)
    elseif key == 'return' or key == 'space' then
        self:buy_item()
    elseif key == 'escape' then
        self:leave_shop()
    end
end

function Shop:buy_item()
    local item = self.items[self.selected]
    if item.name == 'Skip' then
        self:leave_shop()
        return
    end

    if self.money >= item.cost then
        self.money = self.money - item.cost
        print('[Shop] Bought: ' .. item.name)
        -- Future: add modifier to player inventory
        table.remove(self.items, self.selected)
        self.selected = math.min(self.selected, #self.items)
    else
        print('[Shop] Not enough money!')
    end
end

function Shop:leave_shop()
    -- Return to next bowling frame
    self.game.states:switch('bowling')
end

function Shop:exit()
    print('[Shop] Leaving Pro Shop.')
end

return Shop
