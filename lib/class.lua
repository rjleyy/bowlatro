-- Lightweight OOP class helper
-- Usage:
--   local MyClass = Class('MyClass')
--   function MyClass:init(x, y) self.x = x; self.y = y end
--
--   local Child = Class('Child', MyClass)
--   function Child:init(x, y, z) MyClass.init(self, x, y); self.z = z end

local Class = {}
Class.__index = Class

function Class.__call(cls, ...)
    local instance = setmetatable({}, cls)
    if instance.init then
        instance:init(...)
    end
    return instance
end

return function(name, super)
    local cls = {}
    cls.__index = cls
    cls.__name = name or 'unnamed'

    if super then
        setmetatable(cls, {
            __index = super,
            __call = Class.__call
        })
    else
        setmetatable(cls, {
            __call = Class.__call
        })
    end

    cls.super = super

    function cls:is(klass)
        local mt = getmetatable(self)
        while mt do
            if mt == klass then return true end
            mt = mt.super
        end
        return false
    end

    return cls
end
