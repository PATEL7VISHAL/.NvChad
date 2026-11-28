local M = {}

M.get_current_module = function()
  local module = vim.fn.expand "%:r"
  print("file: ", module)

  -- remove src/
  module = module:gsub("^src/", "")
  -- handle mod
  module = module:gsub("/mod$", "")
  -- remove lib/main
  module = module:gsub("^lib$", "")
  module = module:gsub("^main$", "")

  -- path separators -> ::
  module = module:gsub("/", "::")
  print("module: ", module)
  return module
end

function M.nearest_test_name()
  local node = vim.treesitter.get_node()

  while node do
    if node:type() == "function_item" then
      local name_node = node:field("name")[1]

      if name_node then
        return vim.treesitter.get_node_text(name_node, 0)
      end
    end

    node = node:parent()
  end

  return nil
end

M.run_test = function(module)
  if module == nil then
    return
  end

  -- preparing cmd
  local cmd
  if module == "" then
    cmd = "cargo test -- --nocapture"
  else
    cmd = "cargo test " .. module .. " -- --nocapture"
  end

  print("Running: " .. cmd)

  -- -- open terminal split
  -- vim.cmd "botright split"
  -- vim.cmd "resize 15"
  --
  -- vim.cmd("terminal " .. cmd)
  --
  -- -- enter insert mode automatically
  -- vim.cmd "startinsert"

  -- open float terminal
  -- term.toggle({
  --     pos = "float",
  --     id = "floatTerm",
  -- })

  require("nvchad.term").toggle { pos = "float", id = "floatTerm" }

  -- wait slightly for terminal creation
  vim.defer_fn(function()
    local bufnr = vim.api.nvim_get_current_buf()

    local chan = vim.b[bufnr].terminal_job_id

    if chan then
      vim.api.nvim_chan_send(chan, cmd .. "\n")
    end
  end, 100)
end

M.run_test_under_cursor = function()
  local module = M.nearest_test_name()
  M.run_test(module)
end

M.run_current_file_tests = function()
  local module = M.get_current_module()
  M.run_test(module)
end

return M
