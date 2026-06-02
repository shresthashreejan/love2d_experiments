local debug = require("src.debug")
local input = require("src.input")
local player = require("src.player")

function love.load()
    player.load()
end

function love.update(dt)
    player.update(dt)
end

function love.draw()
    debug.showFPS()
    player.draw()
end

function love.keypressed(key)
    input.handler(key)
end