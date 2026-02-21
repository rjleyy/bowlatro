-- Menu Helper
-- Simple clickable text menu system for fast iteration and testing.

local Class = require('lib.class')

local MenuHelper = Class('MenuHelper')

function MenuHelper:init(options, callbacks)
    self.options = options or {}   -- list of { label = "text" }
    self.callbacks = callbacks or {} -- list of functions
    self.selected = 1
end

function MenuHelper:set_options(options, callbacks)
    self.options = options
    self.callbacks = callbacks
    self.selected = 1
end

function MenuHelper:keypressed(key)
    if key == 'up' or key == 'w' then
        self.selected = math.max(1, self.selected - 1)
    elseif key == 'down' or key == 's' then
        self.selected = math.min(#self.options, self.selected + 1)
    elseif key == 'return' or key == 'space' then
        self:select()
    end
end

function MenuHelper:select()
    local cb = self.callbacks[self.selected]
    if cb then cb() end
end

function MenuHelper:draw(pass, x, y, z, scale)
    x = x or 0
    y = y or 1.0
    z = z or -3
    scale = scale or 0.08

    for i, option in ipairs(self.options) do
        local prefix = (i == self.selected) and '> ' or '  '
        local offset_y = y - (i * scale * 3)
        pass:setColor(i == self.selected and { 1, 1, 0.3 } or { 0.8, 0.8, 0.8 })
        pass:text(prefix .. option.label, x, offset_y, z, scale)
    end
    pass:setColor(1, 1, 1)
end

return MenuHelper
