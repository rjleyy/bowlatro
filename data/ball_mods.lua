-- Ball Modifier Definitions
-- Each entry defines a ball mod: id, name, description, rarity, and effect hooks.

return {
    {
        id = 'heavy_ball',
        name = 'Heavy Ball',
        description = 'Increases pin knockdown force. +2 pins per throw.',
        rarity = 'common',
        mod_type = 'ball',
        score_bonus = 20,
        effect = function(ball)
            ball.weight = ball.weight + 4
        end,
    },
    {
        id = 'curve_master',
        name = 'Curve Master',
        description = 'Ball curves toward the center, reducing gutter chance.',
        rarity = 'uncommon',
        mod_type = 'ball',
        score_bonus = 0,
        score_mult = 1.1,
        effect = function(ball)
            ball.spin.x = ball.spin.x + 2.0
        end,
    },
    {
        id = 'fireball',
        name = 'Fireball',
        description = 'Ball explodes on impact! Knocks adjacent pins too.',
        rarity = 'rare',
        mod_type = 'ball',
        score_bonus = 0,
        score_mult = 1.5,
        effect = function(ball)
            -- Future: add explosion radius to ball
        end,
    },
}
