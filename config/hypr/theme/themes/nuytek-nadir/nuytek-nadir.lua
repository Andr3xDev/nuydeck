local palette = require("theme.palette")

local color = palette({
    bg = "#121212",
    surface = "#181818",
    border_muted = "#313131",
    border = "#393939",
    border_strong = "#484848",
    text_muted = "#869B94",
    text_secondary = "#ADBEB8",
    text_primary = "#E7EFEC",

    turquoise = "#5AE2DD",
    turquoise_surface = "#003C3A",
    aquamarine = "#65CBA0",
    aquamarine_surface = "#023D29",
    blue = "#9BCAE6",
    blue_surface = "#223642",

    red = "#FA777E",
    red_surface = "#4D2527",
    green = "#65CBA0",
    green_surface = "#023D29",
    orange = "#E18E22",
    orange_surface = "#432E17",

    yellow = "#D1D071",
    yellow_surface = "#35350D",
    purple = "#C2AFFE",
    purple_surface = "#362955",
    pink = "#F09CE6",
    pink_surface = "#452641",
})

color.border_active = color.border
color.border_inactive = color.border_muted

return color
