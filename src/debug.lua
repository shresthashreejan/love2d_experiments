local debug = {}

function debug.show_fps()
    local x, y = 10, 10
    love.graphics.setColor(1, 1, 1)
    love.graphics.print("FPS: " .. tostring(love.timer.getFPS()), x, y)
end

return debug