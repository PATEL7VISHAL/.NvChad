require "nvchad.options"

-- add yours here!
local o = vim.o
-- o.cursorlineopt ='both' -- to enable cursorline!
o.relativenumber = true
o.scrolloff = 8
o.sidescrolloff = 8
o.wrap = false
o.swapfile = false
o.splitright = true
-- o.lazyredraw =

o.foldenable = true
o.foldlevel = 99
o.foldlevelstart = 99
o.foldmethod = "expr"
o.foldexpr = "v:lua.vim.treesitter.foldexpr()"

function _G.custom_foldtext()
  local buf = vim.api.nvim_get_current_buf()
  local row = vim.v.foldstart - 1
  local line = vim.api.nvim_buf_get_lines(buf, row, row + 1, false)[1] or ""
  local result = {}

  local ok, parser = pcall(vim.treesitter.get_parser, buf)
  if ok and parser then
    local query = vim.treesitter.query.get(parser:lang(), "highlights")
    if query then
      local tree = parser:parse({ row, row + 1 })[1]
      if tree then
        local hls = {}
        for id, node in query:iter_captures(tree:root(), buf, row, row + 1) do
          local sr, sc, er, ec = node:range()
          if sr <= row and er >= row then
            local s = sr == row and sc or 0
            local e = er == row and ec or #line
            local hl = "@" .. query.captures[id]
            for i = s + 1, e do
              hls[i] = hl
            end
          end
        end

        local i = 1
        while i <= #line do
          local hl = hls[i] or "Normal"
          local j = i + 1
          while j <= #line and (hls[j] or "Normal") == hl do
            j = j + 1
          end
          table.insert(result, { line:sub(i, j - 1), hl })
          i = j
        end
      end
    end
  end

  if #result == 0 then
    table.insert(result, { line, "Normal" })
  end

  local count = vim.v.foldend - vim.v.foldstart
  table.insert(result, { (" ... (%d)"):format(count), "Comment" })
  return result
end

o.foldtext = "v:lua.custom_foldtext()"
vim.opt.foldcolumn = "0"
-- vim.opt.fillchars:append({fold = " "})
vim.opt.fillchars:append { eob = " ", fold = " ", foldopen = "", foldsep = " ", foldclose = "", lastline = " " }
vim.opt.shell = "/usr/bin/fish"

-- Combine signcolumn (gitsigns/diagnostics) and closed-fold icon in one gutter column
function _G.custom_statuscolumn()
  if vim.v.virtnum ~= 0 then
    return ""
  end
  local lnum = vim.v.lnum
  if vim.fn.foldclosed(lnum) == lnum then
    return "%#FoldColumn# %*%=%l "
  end
  return "%s%=%l "
end

o.statuscolumn = "%!v:lua.custom_statuscolumn()"
