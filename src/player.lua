local player = {}
local speed = 400
local screenW, screenH = love.graphics.getDimensions()

function player.load()
    player.x = screenW / 2
    player.y = screenH / 2
end

function player.update(dt)
    player.controller(dt)
end

function player.draw()
    love.graphics.rectangle("fill", player.x, player.y, 20, 20)
end

function player.controller(dt)
    local dx, dy = 0, 0

    if love.keyboard.isDown("w") then
        dy = dy - 1
    end
    if love.keyboard.isDown("s") then
        dy = dy + 1
    end
    if love.keyboard.isDown("a") then
        dx = dx - 1
    end
    if love.keyboard.isDown("d") then
        dx = dx + 1
    end

    local len = math.sqrt(dx * dx + dy * dy)
    if len > 0 then
        dx = dx / len
        dy = dy / len
    end

    player.x = player.x + dx * speed * dt
    player.y = player.y + dy * speed * dt
end

return player