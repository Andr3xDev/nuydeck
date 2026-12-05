local palette = require("theme.palette")

local color = palette({
    border_muted = "#E3E3E3",
    border = "#DBDBDB",
})

color.border_active = color.border
color.border_inactive = color.border_muted

return color
