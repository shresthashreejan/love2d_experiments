local item_spawner = {}

local circles = {}
local spawn_timer = 0
local spawn_interval = 0.01

function item_spawner.update(dt)
    spawn_timer = spawn_timer + dt
    while spawn_timer >= spawn_interval do
        spawn_timer = spawn_timer - spawn_interval

        table.insert(circles, {
            x = math.random(0, 1280),
            y = math.random(0, 720)
        })
    end
end

function item_spawner.draw()
    love.graphics.setColor(1, 0, 0)
    for _, c in ipairs(circles) do
        love.graphics.circle("fill", c.x, c.y, 10)
    end
    love.graphics.setColor(1, 1, 1)
    love.graphics.print("Count: " .. #circles, 10, 20)
end

return item_spawner