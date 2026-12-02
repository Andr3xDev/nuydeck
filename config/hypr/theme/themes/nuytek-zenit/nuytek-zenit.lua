local palette = require("theme.palette")

local color = palette({
    bg = "#EFEFEF",
    surface = "#F7F7F7",
    border_muted = "#D1D1D1",
    border = "#C8C8C8",
    border_strong = "#B8B8B8",
    text_muted = "#556761",
    text_secondary = "#2F3B37",
    text_primary = "#14211D",

    turquoise = "#006561",
    turquoise_surface = "#A3E6E2",
    aquamarine = "#15563C",
    aquamarine_surface = "#AFE6CB",
    blue = "#2F5C74",
    blue_surface = "#C2DBEB",

    red = "#A82B3B",
    red_surface = "#FDC8C8",
    green = "#15563C",
    green_surface = "#AFE6CB",
    orange = "#854F01",
    orange_surface = "#EED2B7",

    yellow = "#656207",
    yellow_surface = "#D9DBAF",
    purple = "#634F96",
    purple_surface = "#DBCEFF",
    pink = "#8C3D82",
    pink_surface = "#F0C9EA",
})

color.border_active = color.border
color.border_inactive = color.border_muted

return color
