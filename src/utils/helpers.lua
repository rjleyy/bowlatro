-- Utility Helpers
-- General-purpose utility functions.

local Helpers = {}

--- Deep copy a table
function Helpers.deep_copy(orig)
    if type(orig) ~= 'table' then return orig end
    local copy = {}
    for k, v in pairs(orig) do
        copy[Helpers.deep_copy(k)] = Helpers.deep_copy(v)
    end
    return setmetatable(copy, getmetatable(orig))
end

--- Shallow merge table b into table a
function Helpers.merge(a, b)
    for k, v in pairs(b) do
        a[k] = v
    end
    return a
end

--- Linear interpolation
function Helpers.lerp(a, b, t)
    return a + (b - a) * t
end

--- Clamp a value between min and max
function Helpers.clamp(value, min, max)
    return math.max(min, math.min(max, value))
end

--- Pick a random element from a list
function Helpers.random_pick(list)
    if #list == 0 then return nil end
    return list[math.random(#list)]
end

--- Weighted random pick. Items = { {value, weight}, ... }
function Helpers.weighted_pick(items)
    local total = 0
    for _, item in ipairs(items) do
        total = total + item[2]
    end
    local r = math.random() * total
    local acc = 0
    for _, item in ipairs(items) do
        acc = acc + item[2]
        if r <= acc then
            return item[1]
        end
    end
    return items[#items][1]
end

--- Shuffle a list in place (Fisher-Yates)
function Helpers.shuffle(list)
    for i = #list, 2, -1 do
        local j = math.random(i)
        list[i], list[j] = list[j], list[i]
    end
    return list
end

return Helpers
