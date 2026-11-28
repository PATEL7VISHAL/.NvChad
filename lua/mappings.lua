require "nvchad.mappings"

-- add yours here
local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")
map("n", "<leader>e", "<cmd>NvimTreeToggle<CR>")
map("n", "<C-S-e>", "<cmd>NvimTreeFocus<CR>")
map("n", "m", ":mark ", { desc = "Mark" })
-- map("n", "<C-d>", "<C-d>zz", { desc = "half window down with window center" })
-- map("n", "<C-u>", "<C-u>zz", { desc = "half window up with window center" })
map("x", "<leader>p", '"_dP', { desc = "persist past" })

map("n", "<S-l>", function()
  require("nvchad.tabufline").next()
end, { desc = "buffer goto next" })

map("n", "<S-h>", function()
  require("nvchad.tabufline").prev()
end, { desc = "buffer goto next" })

-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")

-- inlay hint
map("n", "<leader>L", function()
  vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled { bufnr = 0 }, { bufnr = 0 })
end, { desc = "Toggle Inlay Hint" })

-- terminal
map("t", "jk", "<C-\\><C-n>", { desc = "Switch to Normal mode from Termianl" })
map("t", "<C-l>", "<Right>", { desc = "Shortcut for right arrow key for completion in terminal" })

-- diagnostics
map("n", "<leader>df", vim.diagnostic.open_float, { desc = "Open Diagnostics in floating window" })
map("n", "]d", function()
  vim.diagnostic.jump { count = 1, float = true }
end, { desc = "Next Diagnostic (with float)" })
map("n", "[d", function()
  vim.diagnostic.jump { count = -1, float = true }
end, { desc = "Previous Diagnostic (with float)" })

-- lsp
map("n", "K", function() -- lsp hover
  vim.lsp.buf.hover { border = "rounded" }
end, { desc = "Lsp hover" })
map("n", "<leader>lr", require "nvchad.lsp.renamer", { desc = "NvRenamer" })
map("n", "<leader>ca", vim.lsp.buf.code_action, { desc = "Lsp Code Action" })
map("n", "gp", require("utils.lsp").peek_definition, { desc = "Peek Definition" })

local diagnostic_config = {
  severity = {
    min = vim.diagnostic.severity.WARN,
  },
}
map("n", "<leader>dl", function()
  if vim.diagnostic.config().virtual_text then
    vim.diagnostic.config {
      virtual_text = false,
      virtual_lines = diagnostic_config,
    }
  else
    vim.diagnostic.config {
      virtual_text = diagnostic_config,
      virtual_lines = false,
    }
  end
end, { desc = "Toggle virtual lines" })

-- telescope
map("n", "<leader>fs", function()
  require("telescope.builtin").lsp_document_symbols {
    layout_config = {
      width = 0.9,
      preview_width = 0.6,
      prompt_position = "bottom",
    },
  }
end, { desc = "LSP Document Symbols" })
map("n", "<leader>ff", "<cmd>Telescope find_files<cr>", { desc = "telescope find files" })
map("n", "<leader>fc", "<cmd>Telescope grep_string<cr>", { desc = "telescope grep current word" })

-- config
map("n", "<leader>rr", ":luafile %<CR>", { desc = "Reload current config file" })

-- git
map("n", "]h", function()
  require("gitsigns").nav_hunk "next"
end, { desc = "Next Git Hunk" })
map("n", "[h", function()
  require("gitsigns").nav_hunk "prev"
end, { desc = "Previous Git Hunk" })
-- map("n", "<leader>gd", "<cmd>Gitsigns diffthis<cr>", { desc = "Git Diff view for current buffer" })
-- map("n", "<leader>gd", "<cmd>DiffviewOpen<cr>", { desc = "Git Diff view for current buffer" })

-- rust
-- map("n", "<leader>rf", ":RustFmt<CR>", { desc = "Rust Format" })
map("n", "<leader>rf", ":!cargo fmt<cr><cr>", { desc = "Rust Format" })

-- map("n", "<leader>rtt", ":RustFmt<CR>", { desc = "Rust run test on current file" })
map("n", "<leader>rtt", require("utils.rust").run_current_file_tests, { desc = "Rust run test on current file" })
map("n", "<leader>rtc", require("utils.rust").run_test_under_cursor, { desc = "Rust run under current cursor" })

map(
  "n",
  "<leader>cl",
  ":let @+ = expand('%:.') . ':' . line('.') . ':' . col('.')<CR>",
  { desc = "Copy current buff file location" }
)

map("i", "<C-j>", 'copilot#Accept("")', {
  expr = true,
  replace_keycodes = false,
  desc = "Accept Copilot suggestion",
})
