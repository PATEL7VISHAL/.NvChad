return {
  {
    "Bekaboo/dropbar.nvim",
    -- optional, but required for fuzzy finder support
    dependencies = {
      "nvim-telescope/telescope-fzf-native.nvim",
    },
    event = "UIEnter",
    -- event = "LspAttach",

    opts = function(_, opts)
      opts.bar = opts.bar or {}
      local default_enable = opts.bar.enable or require("dropbar.configs").opts.bar.enable

      opts.bar.enable = function(buf, win, info)
        buf = buf or vim.api.nvim_get_current_buf()
        if vim.bo[buf].filetype == "codecompanion" or vim.bo[buf].filetype == "codecompanion_chat_input" then
          return false
        end
        return type(default_enable) == "function" and default_enable(buf, win, info) or default_enable == true
      end
    end,

    config = function(_, opts)
      require("dropbar").setup(opts)
      local dropbar_api = require "dropbar.api"
      vim.keymap.set("n", "<leader>;", dropbar_api.pick, { desc = "Pick symbols in winbar" })
      -- vim.keymap.set("n", "[;", dropbar_api.select_next_context, { desc = "Select previous context" })
      -- vim.keymap.set("n", "];", dropbar_api.select_next_context, { desc = "Select next context" })
    end,
    -- enabled = false,
  },

  {
    --TODO: need to improve this later
    "lukas-reineke/indent-blankline.nvim",
    enabled = false,
  },

  {
    "nvim-telescope/telescope.nvim",
    dependencies = {
      "nvim-telescope/telescope-fzf-native.nvim",
    },
    opts = function(_, opts)
      local actions = require "telescope.actions"
      local action_state = require "telescope.actions.state"
      local launch_quickfix = function(bufnr)
        local picker = action_state.get_current_picker(bufnr)
        local selected = picker:get_multi_selection()

        if #selected > 0 then
          actions.send_selected_to_qflist(bufnr)
        else
          actions.send_to_qflist(bufnr)
        end

        actions.open_qflist(bufnr)
      end

      opts.defaults = opts.defaults or {}
      opts.defaults.mappings = vim.tbl_deep_extend("force", opts.defaults.mappings or {}, {
        i = {
          ["<C-q>"] = launch_quickfix,
        },
        n = {
          ["<C-q>"] = launch_quickfix,
        },
      })

      opts.pickers = {
        find_files = {
          previewer = false, -- I just added for me
          -- hidden = true, -- To show hiddne files
          -- no_ignore = true, -- To show gitignored files
          -- no_ignore_parent = true,

          --PERF: NOT WOKRING
          -- additional_args = function(_)
          --   return { "-o", "-wholename", "./.logs/*" }
          -- end,

          -- file_ignore_patterns = { -- Your custom paths to ignore
          --   "node_modules",
          --   "build/",
          --   "%.lock",
          --   "dist/",
          --   "%.git/",
          --   "%.next/",
          -- },
        },
      }

      opts.extensions = vim.tbl_deep_extend("force", opts.extensions or {}, {
        fzf = {
          fuzzy = true, -- true for fuzzy matching
          override_generic_sorter = true,
          override_file_sorter = true,
          case_mode = "smart_case", -- or "ignore_case" / "respect_case"
        },
      })
      return opts
    end,
    config = function(_, opts)
      dofile(vim.g.base46_cache .. "telescope")
      local telescope = require "telescope"
      telescope.setup(opts)
      pcall(telescope.load_extension, "fzf")
    end,
  },

  {
    "nvim-tree/nvim-tree.lua",
    opts = function(_, opts)
      opts.filters = {
        dotfiles = false,
        exclude = { ".logs" },
      }
      opts.view = {
        adaptive_size = true,
        side = "right",
        width = 30,
        preserve_window_proportions = true,
      }
      return opts
    end,
  },

  -- {
  --   "mg979/vim-visual-multi",
  --   -- event = "bufferAttech",
  --   event = "UIEnter",
  --   branch = "master",
  -- },

  {
    "MeanderingProgrammer/render-markdown.nvim",
    lazy = true,
    -- event = "BufEnter",
    -- dependencies = { "nvim-treesitter/nvim-treesitter", "echasnovski/mini.nvim" }, -- if you use the mini.nvim suite
    -- dependencies = { 'nvim-treesitter/nvim-treesitter', 'echasnovski/mini.icons' }, -- if you use standalone mini plugins
    cmd = { "RenderMarkdown" },
    -- dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" }, -- if you prefer nvim-web-devicons
    dependencies = { "nvim-tree/nvim-web-devicons" }, -- if you prefer nvim-web-devicons
    ft = { "markdown", "codecompanion", "codecompanion_chat_input" },
    ---@module 'render-markdown'
    ---@type render.md.UserConfig
    opts = {
      file_types = { "markdown", "codecompanion", "codecompanion_chat_input" },
      render_modes = { "n", "c", "i" },
      ignore = function(buf)
        local ft = vim.bo[buf].filetype
        if ft == "codecompanion" or ft == "codecompanion_chat_input" then
          return false
        end
        return vim.bo[buf].buftype == "nofile"
      end,
    },
    config = function(_, opts)
      dofile(vim.g.base46_cache .. "render-markdown")
      require("render-markdown").setup(opts)
    end,
  },

  {
    "hedyhli/outline.nvim",
    lazy = true,
    -- event = "BufEnter",
    cmd = { "Outline", "OutlineOpen" },
    keys = {
      { "<leader>o", "<cmd>Outline<CR>", desc = "Toggle Outline" },
    },
    opts = {
      outline_window = {
        position = "right",
        -- split_command = "botright vs",
      },
      preview_window = {
        live = true,
      },
    },
  },

  {
    --find and replace
    "nvim-pack/nvim-spectre",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "folke/trouble.nvim",
    },
    keys = {
      { "<leader>S", '<cmd>lua require("spectre").toggle()<CR>', desc = "Find and Replace" },
      {
        "<leader>sw",
        '<cmd>lua require("spectre").open_visual({select_word=true})<CR>',
        desc = "Search current word",
        mode = { "n", "v" },
      },
      {
        "<leader>sp",
        '<cmd>lua require("spectre").open_file_search({select_word=true})<CR>',
        desc = "Search on current file",
      },
    },
  },

  {
    --PERF: it has some perfomanace impect
    "RRethy/vim-illuminate",
    event = "VeryLazy",
    opts = {
      delay = 300,
      under_cursor = false,
      large_file_cutoff = 2000,
      large_file_overrides = {
        providers = { "lsp", "treesitter" },
      },
    },
    config = function(_, opts)
      local illuminate = require "illuminate"
      illuminate.configure(opts)
      vim.keymap.set("n", "]]", function()
        illuminate.goto_next_reference()
      end, { desc = "Next illuminate reference" })
      vim.keymap.set("n", "[[", function()
        illuminate.goto_prev_reference()
      end, { desc = "Prev illuminate reference" })

      --TODO:
      -- vim.keymap.set("t", "]]", function()
      --   illuminate.goto_next_reference()
      -- end, { desc = "Next illuminate reference" })
      -- vim.keymap.set("t", "[[", function()
      --   illuminate.goto_prev_reference()
      -- end, { desc = "Prev illuminate reference" })
    end,
  },

  -- {
  --   "sindrets/diffview.nvim", -- optional - Diff integration
  --   cmd = "DiffviewOpen",
  --   opts = {
  --     -- enhanced_diff_hl = true, -- See |diffview-config-enhanced_diff_hl|
  --     file_panel = {
  --       -- listing_style = "tree", -- One of 'list' or 'tree'
  --       -- tree_options = { -- Only applies when listing_style is 'tree'
  --       --   flatten_dirs = true, -- Flatten dirs that only contain one single dir
  --       --   folder_statuses = "only_folded", -- One of 'never', 'only_folded' or 'always'.
  --       -- },
  --       win_config = { -- See |diffview-config-win_config|
  --         position = "right",
  --         -- width = 35,
  --         -- win_opts = {},
  --       },
  --     },
  --   },
  --   keys = {
  --     { "<leader>gd", "<cmd>DiffviewOpen<cr>", desc = "Git Diff view for current buffer" },
  --     { "<leader>gD", "<cmd>DiffviewClose<cr>", desc = "Close Git Diff view" },
  --   },
  -- },

  {
    "esmuellert/vscode-diff.nvim",
    dependencies = { "MunifTanjim/nui.nvim" },
    cmd = "CodeDiff",
    keys = {
      { "<leader>gd", "<cmd>CodeDiff<cr>", desc = "Toggle Git Diff view for current buffer" },
      { "<leader>gc", "<cmd>CodeDiff file HEAD<cr>", desc = "Toggle Git Diff view for current buffer" },
    },
  },

  -- multi cursor
  -- {
  --   "smoka7/multicursors.nvim",
  --   event = "VeryLazy",
  --   dependencies = {
  --     "nvimtools/hydra.nvim",
  --   },
  --   opts = {},
  --   cmd = { "MCstart", "MCvisual", "MCclear", "MCpattern", "MCvisualPattern", "MCunderCursor" },
  --   keys = {
  --     {
  --       mode = { "v", "n" },
  --       "<Leader>m",
  --       "<cmd>MCstart<cr>",
  --       desc = "Create a selection for selected text or word under the cursor",
  --     },
  --   },
  -- },
}
