local debug = {}

function debug.showFPS()
    local x, y = 10, 10
    love.graphics.print("FPS: " .. tostring(love.timer.getFPS()), x, y)
end

return debug