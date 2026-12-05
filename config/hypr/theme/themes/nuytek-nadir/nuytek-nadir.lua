local palette = require("theme.palette")

local color = palette({
    border_muted = "#282828",
    border = "#2F2F2F",
})

color.border_active = color.border
color.border_inactive = color.border_muted

return color
