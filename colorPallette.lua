local ColorPallette = {}
ColorPallette.__index = ColorPallette

function ColorPallette:new(colors)
    local colorTable = {}

    for _, color in ipairs(colors or {}) do
        colorTable[color.id] = color.color
    end

    return setmetatable({
        colors = colorTable,
    }, ColorPallette)
end

function ColorPallette:getColorById(id)
    if not self.colors[id] then
        error("Color with id '" .. id .. "' does not exist in the pallette.")
    end

    return self.colors[id]
end

return ColorPallette