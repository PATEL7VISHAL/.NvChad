return {
  {
    "folke/flash.nvim",
    event = "VeryLazy",
    vscode = true,
    -- ---@type Flash.Config
    opts = {},
    -- stylua: ignore
    keys = {
      { "s",     mode = { "n", "x", "o" }, function() require("flash").jump() end,              desc = "Flash" },
      { "S",     mode = { "n", "o", "x" }, function() require("flash").treesitter() end,        desc = "Flash Treesitter" },
      { "r",     mode = "o",               function() require("flash").remote() end,            desc = "Remote Flash" },
      { "R",     mode = { "o", "x" },      function() require("flash").treesitter_search() end, desc = "Treesitter Search" },
      { "<c-s>", mode = { "c" },           function() require("flash").toggle() end,            desc = "Toggle Flash Search" },
    },
  },
  {
    "nvim-telescope/telescope-fzf-native.nvim",
    build = "make",
    config = function()
      local telescope = require "telescope"
      telescope.setup {
        extensions = {
          fzf = {
            fuzzy = true, -- true for fuzzy matching
            override_generic_sorter = true,
            override_file_sorter = true,
            case_mode = "smart_case", -- or "ignore_case" / "respect_case"
          },
        },
      }
      -- Load the extension
      telescope.load_extension "fzf"
    end,
  },

  {
    "folke/todo-comments.nvim",
    event = "BufEnter",
    dependencies = { "nvim-lua/plenary.nvim" },
    --TODO: some issue on preload vai file
    -- opts = require("configs.todo-comments").opts,
    -- config = require("configs.todo-comments").config,
    opts = {
      highlight = {
        after = "",
      },
    },
    config = function(_, opts)
      require("todo-comments").setup(opts)
      local todo_comments = require "todo-comments"
      local map = vim.keymap.set
      map("n", "]t", function()
        todo_comments.jump_next()
      end, { desc = "Next todo comment" })
      map("n", "[t", function()
        todo_comments.jump_prev()
      end, { desc = "Previous todo comment" })
    end,
  },

  {
    "github/copilot.vim",
    lazy = false,
    init = function()
      -- Keep Tab available for NvChad completion.
      vim.g.copilot_no_tab_map = true
      -- vim.keymap.set("i", "<C-Tab>", 'copilot#Accept("")', {
      --   expr = true,
      --   replace_keycodes = false,
      -- })
    end,
  },

  -- {
  --   "CopilotC-Nvim/CopilotChat.nvim",
  --   lazy = false,
  --   dependencies = {
  --     { "nvim-lua/plenary.nvim", branch = "master" },
  --   },
  --   opts = {},
  -- },

  {
    "olimorris/codecompanion.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-treesitter/nvim-treesitter",
    },
    cmd = { "CodeCompanion", "CodeCompanionChat", "CodeCompanionCLI" },
    opts = {
      interactions = {
        chat = {
          adapter = "copilot_acp",
        },
        inline = {
          adapter = "copilot",
        },
        cli = {
          agent = "copilot",
          agents = {
            copilot = {
              cmd = "copilot",
              args = {},
              description = "GitHub Copilot CLI",
              provider = "terminal",
            },
          },
        },
      },
      display = {
        chat = {
          title = { position = false },
        },
      },

      -- NOTE: The log_level is in `opts.opts`
      opts = {
        log_level = "DEBUG", -- or "TRACE"
      },
    },
    keys = {
      { "<leader>aa", "<cmd>CodeCompanion<cr>", desc = "Code Companion" },
      { "<leader>ac", "<cmd>CodeCompanionChat<cr>", desc = "Code Companion Chat" },
      { "<leader>at", "<cmd>CodeCompanionCLI<cr>", desc = "Code Companion CLI" },
    },
  },

  -- Flash Telescope config
  -- {
  -- "nvim-telescope/telescope.nvim",
  -- optional = true,
  -- opts = function(_, opts)
  --   local function flash(prompt_bufnr)
  --     require("flash").jump {
  --       pattern = "^",
  --       label = { after = { 0, 0 } },
  --       search = {
  --         mode = "search",
  --         exclude = {
  --           function(win)
  --             return vim.bo[vim.api.nvim_win_get_buf(win)].filetype ~= "TelescopeResults"
  --           end,
  --         },
  --       },
  --       action = function(match)
  --         local picker = require("telescope.actions.state").get_current_picker(prompt_bufnr)
  --         picker:set_selection(match.pos[1] - 1)
  --       end,
  --     }
  --   end
  --   opts.defaults = vim.tbl_deep_extend("force", opts.defaults or {}, {
  --     mappings = { n = { s = flash }, i = { ["<c-s>"] = flash } },
  --   })
  -- end,
  -- },
}
