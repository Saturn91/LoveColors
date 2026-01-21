local Color = require("color")
local ColorPallette = require("colorPallette")
local colorPallette = nil

function love.load()
    colorPallette = ColorPallette:new({
        {
            id = "ForestGreen",
            color = Color.fromRGB(34, 139, 34),
        },
        {
            id = "DeepSkyBlue",
            color = Color.fromRGB(0, 191, 255),
        },
        {
            id = "SaddleBrown",
            color = Color.fromRGB(139, 69, 19),
        },
    })
end

function love.draw()
    love.graphics.clear(0, 0, 0)

    local forestGreen = colorPallette:getColorById("ForestGreen")
    local deepSkyBlue = colorPallette:getColorById("DeepSkyBlue")
    local saddleBrown = colorPallette:getColorById("SaddleBrown")

    love.graphics.setColor(forestGreen)
    love.graphics.rectangle("fill", 50, 50, 100, 100)

    love.graphics.setColor(deepSkyBlue)
    love.graphics.rectangle("fill", 200, 50, 100, 100)

    love.graphics.setColor(saddleBrown)
    love.graphics.rectangle("fill", 350, 50, 100, 100)
end