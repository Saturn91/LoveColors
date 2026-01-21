--- Color utility module for LÖVE
-- Creates color tables {r, g, b, a} from various inputs (hex, RGB, tables, arrays)
local Color = {}

-- Helper to normalize alpha (0-255 to 0-1)
local function normalizeAlpha(value)
    return value > 1 and value / 255 or value
end

function Color.new(arg1, arg2, arg3, arg4)
    local alpha = 1.0

    -- Handle alpha from arg4 or arg2
    if arg4 then
        if type(arg4) ~= "number" then error("Invalid alpha (arg4): expected number") end
        alpha = normalizeAlpha(arg4)
    elseif arg2 and type(arg1) ~= "number" then  -- arg2 is alpha only if arg1 is not a number
        if type(arg2) ~= "number" then error("Invalid alpha (arg2): expected number") end
        alpha = normalizeAlpha(arg2)
    end

    -- Dispatch based on arg1 type
    if type(arg1) == "string" then
        return Color.fromHex(arg1, alpha)
    elseif type(arg1) == "number" then
        if not arg2 or not arg3 then error("RGB requires 3 numeric values") end
        return Color.fromRGB(arg1, arg2, arg3, alpha)
    elseif type(arg1) == "table" then
        if #arg1 == 3 then
            return Color.fromArray(arg1, alpha)
        elseif arg1.r and arg1.g and arg1.b then
            return Color.fromTable(arg1, alpha)
        else
            error("Invalid table: expected {r,g,b} or {r=r,g=g,b=b}")
        end
    else
        error("Invalid input: expected string, numbers, or table")
    end
end

function Color.fromRGB(r, g, b, a)
    if type(r) ~= "number" or type(g) ~= "number" or type(b) ~= "number" then
        error("RGB values must be numbers")
    end
    if a and type(a) ~= "number" then error("Alpha must be a number") end

    -- Normalize if >1 (assume 0-255)
    if r > 1 or g > 1 or b > 1 then
        r, g, b = r / 255, g / 255, b / 255
    end

    -- Clamp to [0,1]
    r = math.max(0, math.min(1, r))
    g = math.max(0, math.min(1, g))
    b = math.max(0, math.min(1, b))
    a = math.max(0, math.min(1, a or 1))

    return {r, g, b, a}
end

function Color.fromTable(tbl, a)
    if type(tbl) ~= "table" then error("Expected table, got " .. type(tbl)) end
    if type(tbl.r) ~= "number" or type(tbl.g) ~= "number" or type(tbl.b) ~= "number" then
        error("Table must have numeric r, g, b fields")
    end
    return Color.fromRGB(tbl.r, tbl.g, tbl.b, a)
end

function Color.fromHex(hex, a)
    if type(hex) ~= "string" then error("Expected string, got " .. type(hex)) end
    if hex:sub(1,1) ~= "#" then error("Hex must start with # (e.g., #ffeebb or #f0f)") end
    if #hex ~= 7 and #hex ~= 4 then error("Hex must be 4 or 7 chars (e.g., #f0f or #ffeebb)") end

    -- Expand shorthand
    if #hex == 4 then
        hex = "#" .. hex:sub(2,2):rep(2) .. hex:sub(3,3):rep(2) .. hex:sub(4,4):rep(2)
    end

    local r = tonumber(hex:sub(2,3), 16)
    local g = tonumber(hex:sub(4,5), 16)
    local b = tonumber(hex:sub(6,7), 16)

    if not r or not g or not b then error("Invalid hex characters") end

    return Color.fromRGB(r / 255, g / 255, b / 255, a)
end

function Color.fromArray(arr, a)
    if type(arr) ~= "table" then error("Expected table, got " .. type(arr)) end
    if #arr ~= 3 or type(arr[1]) ~= "number" or type(arr[2]) ~= "number" or type(arr[3]) ~= "number" then
        error("Array must be {number, number, number}")
    end
    return Color.fromRGB(arr[1], arr[2], arr[3], a)
end

return Color