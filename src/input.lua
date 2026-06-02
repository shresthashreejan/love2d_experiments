local input = {}

function input.handler(key)
    if key == "escape" then
        love.event.quit()
    end
end

return input