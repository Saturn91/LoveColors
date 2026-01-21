# LoveColors

This repository holds library code for a color management system for Love2D. Instead of manually creating color tables, you can use utilities to create colors from RGB, hex, tables, or arrays, and manage color palettes by ID.

A color can be created from multiple formats (RGB, hex, table, array).

# import into project

You can either load in the folder `src` directly into your love2d project or use this repo as a git submodule

## use as a git submodule

1. `git submodule add https://github.com/Saturn91/LoveColors.git libs/loveColors`
2. in order to allow relative imports use this handy code:

```lua
local packages = {
  "libs/loveColors/?.lua",
}

local current = love.filesystem.getRequirePath and love.filesystem.getRequirePath() or "?.lua;"
love.filesystem.setRequirePath(table.concat(packages, ";") .. ";" .. current)
```

# Setup in code

The below code shows the initial setup

```lua
-- main.lua
local Color = require("libs.loveColors.color")
local ColorPallette = require("libs.loveColors.colorPallette")

local colorPallette = nil

function love.load()
    colorPallette = ColorPallette:new({
        {
            id = "ForestGreen",
            color = Color.new("#228B22"),  -- hex string
        },
        {
            id = "DeepSkyBlue",
            color = Color.new({0, 191, 255}),  -- RGB array
        },
        {
            id = "SaddleBrown",
            color = Color.new({r=139, g=69, b=19}),  -- RGB table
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
```

# Color.new() Examples

The `Color.new()` function can create colors from various inputs:

```lua
-- From hex string (full or shorthand)
local red = Color.new("#ff0000")  -- {1, 0, 0, 1}
local redWithAlpha = Color.new("#ff0000", 0.5)  -- {1, 0, 0, 0.5}
local blue = Color.new("#00f")  -- shorthand for #0000ff, {0, 0, 1, 1}

-- From RGB values (0-255 or 0-1)
local green = Color.new(0, 255, 0)  -- {0, 1, 0, 1}
local greenNormalized = Color.new(0, 1, 0)  -- same as above
local yellowWithAlpha = Color.new(255, 255, 0, 0.8)  -- {1, 1, 0, 0.8}

-- From array {r, g, b}
local purple = Color.new({128, 0, 128})  -- {0.5, 0, 0.5, 1}
local purpleWithAlpha = Color.new({128, 0, 128}, 0.7)  -- {0.5, 0, 0.5, 0.7}

-- From table {r=r, g=g, b=b}
local cyan = Color.new({r=0, g=255, b=255})  -- {0, 1, 1, 1}
local cyanWithAlpha = Color.new({r=0, g=255, b=255}, 0.9)  -- {0, 1, 1, 0.9}
```

# Edit config (e.g change colors)

To update the config, just rerun `ColorPallette:new(config)` with a new config.</content>
<parameter name="filePath">c:\Users\manue\Documents\github\LoveColors\README.md