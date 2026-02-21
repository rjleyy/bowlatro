-- Base Modifier
-- Abstract base class for all modifiers (ball mods, pin mods).
-- Provides common fields and lifecycle hooks.

local Class = require('lib.class')

local Modifier = Class('Modifier')

function Modifier:init(data)
    data             = data or {}
    self.id          = data.id or 'unknown'
    self.name        = data.name or 'Unknown Modifier'
    self.description = data.description or ''
    self.rarity      = data.rarity or 'common' -- common, uncommon, rare, legendary
    self.icon        = data.icon or nil
end

--- Apply this modifier to a target (ball, pin, etc.)
function Modifier:apply(target)
    -- Override in subclasses
end

--- Remove this modifier from a target
function Modifier:remove(target)
    -- Override in subclasses
end

--- Called when a game event fires that this modifier cares about
function Modifier:on_trigger(event, context)
    -- Override in subclasses
end

--- Get a display-friendly string
function Modifier:to_string()
    return string.format('[%s] %s (%s) — %s', self.rarity, self.name, self.id, self.description)
end

return Modifier
