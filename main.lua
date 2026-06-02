local debug = require("src.debug")
local input = require("src.input")
local item_spawner = require("src.item_spawner")
local player = require("src.player")

function love.load()
    player.load()
end

function love.update(dt)
    item_spawner.update(dt)
    player.update(dt)
end

function love.draw()
    item_spawner.draw()
    debug.show_fps()
    player.draw()
end

function love.keypressed(key)
    input.handler(key)
end