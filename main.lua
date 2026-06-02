local debug = require("src.debug")
local input = require("src.input")
local item_spawner = require("src.item_spawner")
local player = require("src.player")

function love.load()
    player.load()
end

function love.update(dt)
    player.update(dt)
end

function love.draw()
    debug.show_fps()
    item_spawner.draw()
    player.draw()
end

function love.keypressed(key)
    input.handler(key)
end