vim.cmd [[
let g:rustfmt_emit_files = 1
let g:rustfmt_detect_version = 1
]]
return {
  "mrcjkb/rustaceanvim",
  version = "^9", -- Recommended
  lazy = false, -- This plugin is already lazy
}
