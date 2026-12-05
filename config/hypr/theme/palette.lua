local function rgb(hex)
    return "rgb(" .. hex:sub(2):lower() .. ")"
end

return function(tokens)
    local color = {}
    for name, hex in pairs(tokens) do
        color[name] = rgb(hex)
    end

    color.shadow_active = "rgba(12121266)"
    color.shadow_inactive = "rgba(00000000)"

    return color
end
