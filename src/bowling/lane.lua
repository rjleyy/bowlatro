-- Lane
-- 3D bowling lane model — dimensions, surface properties, gutter zones.

local Class         = require('lib.class')

local Lane          = Class('Lane')

-- Standard bowling lane dimensions (in meters, scaled for LÖVR)
Lane.DEFAULT_LENGTH = 18.29 -- ~60 feet
Lane.DEFAULT_WIDTH  = 1.06  -- ~3.5 feet
Lane.GUTTER_WIDTH   = 0.24  -- ~9.5 inches

function Lane:init()
    self.length = Lane.DEFAULT_LENGTH
    self.width = Lane.DEFAULT_WIDTH
    self.gutter_width = Lane.GUTTER_WIDTH

    -- Surface properties (affect ball physics)
    self.friction = 0.5
    self.oil_pattern = 'standard' -- future: different oil patterns

    -- 3D position of the lane origin (approach end)
    self.position = { x = 0, y = 0, z = 0 }
end

function Lane:draw(pass)
    -- Placeholder: draw lane as a flat box
    pass:setColor(0.8, 0.6, 0.3) -- wood color
    pass:box(
        self.position.x, self.position.y - 0.05, self.position.z - self.length / 2,
        self.width, 0.1, self.length
    )

    -- Gutters
    pass:setColor(0.3, 0.3, 0.3)
    pass:box(
        self.position.x - self.width / 2 - self.gutter_width / 2,
        self.position.y - 0.1,
        self.position.z - self.length / 2,
        self.gutter_width, 0.1, self.length
    )
    pass:box(
        self.position.x + self.width / 2 + self.gutter_width / 2,
        self.position.y - 0.1,
        self.position.z - self.length / 2,
        self.gutter_width, 0.1, self.length
    )

    pass:setColor(1, 1, 1) -- reset color
end

function Lane:get_pin_area_center()
    return {
        x = self.position.x,
        y = self.position.y,
        z = self.position.z - self.length
    }
end

return Lane
