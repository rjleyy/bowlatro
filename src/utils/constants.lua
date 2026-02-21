-- Constants
-- Global constants, enums, and configuration values.

local Constants = {}

-- Rarity tiers with weights for random generation
Constants.RARITY = {
    COMMON    = { name = 'common', weight = 60, color = { 0.7, 0.7, 0.7 } },
    UNCOMMON  = { name = 'uncommon', weight = 25, color = { 0.2, 0.8, 0.2 } },
    RARE      = { name = 'rare', weight = 12, color = { 0.2, 0.4, 1.0 } },
    LEGENDARY = { name = 'legendary', weight = 3, color = { 1.0, 0.84, 0.0 } },
}

-- Run structure
Constants.MAX_ROUNDS = 8
Constants.FRAMES_PER_ROUND = 3

-- Bowling
Constants.TOTAL_PINS = 10
Constants.MAX_THROWS_PER_FRAME = 2
Constants.BALL_WEIGHT_MIN = 6
Constants.BALL_WEIGHT_MAX = 16

-- Scoring
Constants.BASE_POINTS_PER_PIN = 10
Constants.STRIKE_MULTIPLIER = 3.0
Constants.SPARE_MULTIPLIER = 1.5

-- Economy
Constants.STARTING_MONEY = 50
Constants.INTEREST_RATE = 0.10
Constants.MAX_INTEREST = 5

-- UI Colors
Constants.COLORS = {
    BACKGROUND = { 0.05, 0.05, 0.1 },
    TEXT       = { 1.0, 1.0, 1.0 },
    ACCENT     = { 1.0, 0.84, 0.0 },
    DANGER     = { 0.9, 0.2, 0.2 },
    SUCCESS    = { 0.2, 0.9, 0.3 },
    MONEY      = { 0.2, 0.8, 0.2 },
}

-- Frame result types
Constants.RESULTS = {
    STRIKE = 'strike',
    SPARE  = 'spare',
    OPEN   = 'open',
    GUTTER = 'gutter',
    SPLIT  = 'split',
}

return Constants
