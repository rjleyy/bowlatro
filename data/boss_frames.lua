-- Boss Frame Definitions
-- Each entry defines a boss frame: id, name, description, and special rules.

return {
    {
        id = 'the_kingpin',
        name = 'The Kingpin',
        description = 'All pins are worth 0 unless you get a strike.',
        effect = {
            rule = 'strike_or_nothing',
        },
    },
    {
        id = 'phantom_pins',
        name = 'Phantom Pins',
        description = 'Half the pins are invisible. Good luck.',
        effect = {
            rule = 'invisible_pins',
            invisible_count = 5,
        },
    },
    {
        id = 'the_wall',
        name = 'The Wall',
        description = 'Pins are in a single row. Score is doubled but spares are impossible.',
        effect = {
            rule = 'wall_formation',
            score_mult = 2.0,
        },
    },
}
