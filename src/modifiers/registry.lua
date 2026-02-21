-- Modifier Registry
-- Central registry for all modifier definitions. Supports lookup by id, rarity, and random picks.

local Class = require('lib.class')

local Registry = Class('Registry')

function Registry:init()
    self.modifiers = {} -- id -> modifier data
    self.by_rarity = {} -- rarity -> { id1, id2, ... }
    self.by_type = {} -- mod_type -> { id1, id2, ... }
end

--- Register a modifier definition
function Registry:register(mod_data)
    local id = mod_data.id
    if not id then
        error('[Registry] Modifier must have an id')
    end
    self.modifiers[id] = mod_data

    -- Index by rarity
    local rarity = mod_data.rarity or 'common'
    if not self.by_rarity[rarity] then
        self.by_rarity[rarity] = {}
    end
    table.insert(self.by_rarity[rarity], id)

    -- Index by type
    local mod_type = mod_data.mod_type or 'unknown'
    if not self.by_type[mod_type] then
        self.by_type[mod_type] = {}
    end
    table.insert(self.by_type[mod_type], id)
end

--- Get a modifier definition by id
function Registry:get(id)
    return self.modifiers[id]
end

--- Get all modifier ids of a specific rarity
function Registry:get_by_rarity(rarity)
    return self.by_rarity[rarity] or {}
end

--- Get all modifier ids of a specific type
function Registry:get_by_type(mod_type)
    return self.by_type[mod_type] or {}
end

--- Get N random modifier ids from a pool (rarity or type)
function Registry:get_random(pool, count)
    if not pool or #pool == 0 then return {} end
    count = count or 1

    local result = {}
    local available = {}
    for _, v in ipairs(pool) do table.insert(available, v) end

    for i = 1, math.min(count, #available) do
        local idx = math.random(#available)
        table.insert(result, available[idx])
        table.remove(available, idx)
    end

    return result
end

--- Register all modifiers from a data table (list of definitions)
function Registry:register_all(data_list)
    for _, mod_data in ipairs(data_list) do
        self:register(mod_data)
    end
end

return Registry
