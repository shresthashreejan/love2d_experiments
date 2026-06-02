local item_spawner = {}

local x = {}
local y = {}

local count = 1000

for i = 1, count do
    x[i] = math.random(0, 1280)
    y[i] = math.random(0, 720)
end

function item_spawner.draw()
    love.graphics.setColor(1, 0, 0)
    for i = 1, count do
        love.graphics.circle("fill", x[i], y[i], 10)
    end

    love.graphics.setColor(1, 1, 1)
    love.graphics.print("Count: " .. #x, 10, 20)
end

return item_spawner