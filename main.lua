-- Bowlatro - Main Entry Point
-- A rogue-like bowling game built with LÖVR

local Game = require('src.core.game')

local game

function lovr.load()
    game = Game()
    game:init()
end

function lovr.update(dt)
    if game then
        game:update(dt)
    end
end

function lovr.draw(pass)
    if game then
        game:draw(pass)
    end
end

function lovr.keypressed(key)
    if game then
        game:keypressed(key)
    end
end
