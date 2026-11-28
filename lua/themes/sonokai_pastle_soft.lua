local M = {}

M.base_30 = {
  white = "#e1e3e4",
  darker_black = "#1c1c1c", -- dark gray
  black = "#1f1f1f", -- nvim bg
  black2 = "#232323",
  one_bg = "#2a2a2a",
  one_bg2 = "#303030",
  one_bg3 = "#363636",
  grey = "#3a3a3a",
  grey_fg = "#404040",
  grey_fg2 = "#464646",
  light_grey = "#4c4c4c",
  red = "#f85e84",
  baby_pink = "#fca07f",
  pink = "#ff79c6",
  line = "#303030", -- for lines like vertsplit
  green = "#9ecd6f",
  vibrant_green = "#a5e179",
  nord_blue = "#7ad5f1",
  blue = "#73d0ff",
  yellow = "#E7C664",
  sun = "#f6c177",
  purple = "#9d7cd8",
  dark_purple = "#8c6bd8",
  teal = "#1abc9c",
  orange = "#fca07f",
  cyan = "#7fbbb3",
  statusline_bg = "#1f1f1f",
  lightbg = "#252525",
  pmenu_bg = "#9ecd6f",
  folder_bg = "#9ecd6f",
}

M.base_16 = {
  base00 = "#1f1f1f",
  base01 = "#2a2a2a",
  base02 = "#303030",
  base03 = "#363636",
  base04 = "#404040",
  base05 = "#e1e3e4",
  base06 = "#f0f0f0",
  base07 = "#ffffff",
  base08 = "#f85e84",
  base09 = "#fca07f",
  base0A = "#73d0ff",
  base0B = "#E7C664",
  base0C = "#7fbbb3",
  base0D = "#9ecd6f",
  base0E = "#9d7cd8",
  base0F = "#fca07f",
}

M.type = "dark"
M.base_30 = vim.tbl_extend("force", M.base_30, {
  darker_black = "#313131",
  black = "#353535",
  one_bg = "#3e3e3e",
  one_bg2 = "#474747",
  one_bg3 = "#505050",
  line = "#474747",
  statusline_bg = "#353535",
})
M.base_16 = vim.tbl_extend("force", M.base_16, {
  base00 = "#353535",
  base01 = "#3e3e3e",
  base02 = "#474747",
  base03 = "#505050",
})

M = require("base46").override_theme(M, "sonokai_pastle_soft")

return M
