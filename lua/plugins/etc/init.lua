return {
  require "plugins.etc.leetcode-nvim",

  {
    "rmagatti/auto-session",
    lazy = false,

    ---enables autocomplete for opts
    ---@module "auto-session"
    ---@type AutoSession.Config
    opts = {
      suppressed_dirs = { "~/", "~/Downloads", "/" },
      -- log_level = 'debug',
    },
    keys = {
      { "<leader>ws", "<cmd>AutoSession save<CR>", desc = "Save session from auto-session" },
      { "<leader>wf", "<cmd>AutoSession search<CR>", desc = "Search session from auto-session" },
    },
  },

  {
    "nvzone/typr",
    dependencies = "nvzone/volt",
    cmd = { "Typr", "TyprStats" },
    opts = {
      wpm_goal = 120,
      stats_filepath = vim.fn.stdpath "data" .. "/config",
    },
  },

  {
    "shahshlok/vim-coach.nvim",
    dependencies = {
      "nvim-telescope/telescope.nvim",
      "nvim-lua/plenary.nvim",
    },
    opts = {},
    -- config = function()
    --   require("vim-coach").setup()
    -- end,
    keys = {
      { "<leader>?", "<cmd>VimCoach<cr>", desc = "Vim Coach" },
    },
  },

  -- move lang syntax highlighting
  {
    "yanganto/move.vim",
    branch = "sui-move",
    ft = { "move" }, -- Automatically load for 'move' filetype
  },
  {
    "josephburgess/nvumi",
    cmd = { "Nvumi" },
    opts = {
      virtual_text = "newline", -- or "inline"
      prefix = " = ", -- prefix shown before the output
      date_format = "iso", -- or: "uk", "us", "long"
      width = 0.6, -- 0–1 = fraction of terminal width, >1 = absolute columns
      height = 0.6, -- 0–1 = fraction of terminal height, >1 = absolute lines
      keys = {
        run = "<CR>", -- run/refresh calculations
        reset = "R", -- reset buffer
        yank = "<leader>y", -- yank output of current line
        yank_all = "<leader>Y", -- yank all outputs
      },
      -- see below for more on custom conversions/functions
      custom_conversions = {},
      custom_functions = {},
    },
    keys = {
      { "<leader>no", "<CMD>Nvumi<CR>", { desc = "Open nvumi" } },
    },
  },
}
