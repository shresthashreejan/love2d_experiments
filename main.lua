local player = require("src.player")

function love.load()
    player.load()
end

function love.update(dt)
    player.update(dt)
end

function love.draw()
    love.graphics.print("FPS: " .. tostring(love.timer.getFPS()), 10, 10)
    player.draw()
end

function love.keypressed(key)
    if key == "escape" then
        love.event.quit()
    end
end