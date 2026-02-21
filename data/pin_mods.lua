-- Pin Modifier Definitions
-- Each entry defines a pin mod: id, name, description, rarity, and effect hooks.

return {
    {
        id = 'golden_pin',
        name = 'Golden Pin',
        description = 'One pin is worth 3x points when knocked down.',
        rarity = 'uncommon',
        mod_type = 'pin',
        effect = function(pin)
            pin.point_value = pin.point_value * 3
        end,
    },
    {
        id = 'sticky_pin',
        name = 'Sticky Pin',
        description = 'This pin is harder to knock down, but worth 5x if you do.',
        rarity = 'rare',
        mod_type = 'pin',
        effect = function(pin)
            pin.point_value = pin.point_value * 5
            -- Future: increase pin mass / stability
        end,
    },
    {
        id = 'bomb_pin',
        name = 'Bomb Pin',
        description = 'When knocked down, takes out 2 adjacent pins with it.',
        rarity = 'rare',
        mod_type = 'pin',
        effect = function(pin)
            -- Future: add chain-reaction explosion
        end,
    },
}
