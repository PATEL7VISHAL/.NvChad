local M = {}

local defaults = {
  width = 0.75,
  height = 0.55,
  border = "rounded",
}

local function extract_location(result)
  local item = vim.islist(result) and result[1] or result
  if not item then
    return nil
  end

  local uri = item.targetUri or item.uri
  local range = item.targetSelectionRange or item.targetRange or item.range
  if not uri or not range then
    return nil
  end

  return {
    uri = uri,
    lnum = range.start.line + 1,
    col = range.start.character,
  }
end

local function open_peek_win(loc, opts)
  local origin_win = vim.api.nvim_get_current_win()
  local buf = vim.uri_to_bufnr(loc.uri)
  vim.fn.bufload(buf)

  local width = math.floor(vim.o.columns * opts.width)
  local height = math.floor(vim.o.lines * opts.height)
  local row = math.floor((vim.o.lines - height) / 2) - 1
  local col = math.floor((vim.o.columns - width) / 2)

  local filename = vim.fn.fnamemodify(vim.uri_to_fname(loc.uri), ":~:.")
  local win = vim.api.nvim_open_win(buf, true, {
    relative = "editor",
    width = width,
    height = height,
    row = math.max(row, 0),
    col = math.max(col, 0),
    style = "minimal",
    border = opts.border,
    title = (" %s:%d "):format(filename, loc.lnum),
    title_pos = "center",
  })

  vim.wo[win].number = false
  vim.wo[win].cursorline = true
  vim.api.nvim_win_set_cursor(win, { loc.lnum, loc.col })
  vim.api.nvim_win_call(win, function()
    vim.cmd "normal! zz"
  end)

  local function close_peek()
    if vim.api.nvim_win_is_valid(win) then
      vim.api.nvim_win_close(win, true)
    end
    if vim.api.nvim_win_is_valid(origin_win) then
      vim.api.nvim_set_current_win(origin_win)
    end
  end

  local function jump_to_def()
    close_peek()
    if vim.api.nvim_win_is_valid(origin_win) then
      vim.api.nvim_win_set_buf(origin_win, buf)
      vim.api.nvim_win_set_cursor(origin_win, { loc.lnum, loc.col })
      vim.cmd "normal! zz"
    end
  end

  local map_keys = { "q", "<Esc>", "<CR>" }
  local prev_maps = {}
  for _, lhs in ipairs(map_keys) do
    local existing = vim.fn.maparg(lhs, "n", false, true)
    if existing and not vim.tbl_isempty(existing) and existing.buffer == 1 then
      prev_maps[lhs] = existing
    end
  end

  vim.keymap.set("n", "q", close_peek, { buffer = buf, nowait = true, desc = "Close peek window" })
  vim.keymap.set("n", "<Esc>", close_peek, { buffer = buf, nowait = true, desc = "Close peek window" })
  vim.keymap.set("n", "<CR>", jump_to_def, { buffer = buf, nowait = true, desc = "Jump to definition" })

  vim.api.nvim_create_autocmd("WinClosed", {
    pattern = tostring(win),
    once = true,
    callback = function()
      if not vim.api.nvim_buf_is_valid(buf) then
        return
      end
      for _, lhs in ipairs(map_keys) do
        pcall(vim.keymap.del, "n", lhs, { buffer = buf })
        if prev_maps[lhs] then
          vim.fn.mapset("n", false, prev_maps[lhs])
        end
      end
    end,
  })
end

function M.peek_definition(user_opts)
  local opts = vim.tbl_deep_extend("force", defaults, user_opts or {})
  local bufnr = vim.api.nvim_get_current_buf()
  local clients = vim.lsp.get_clients { bufnr = bufnr, method = "textDocument/definition" }

  if #clients == 0 then
    vim.notify("No LSP client with definition support", vim.log.levels.INFO)
    return
  end

  local params = vim.lsp.util.make_position_params(0, clients[1].offset_encoding)
  vim.lsp.buf_request(bufnr, "textDocument/definition", params, function(err, result)
    if err or not result or vim.tbl_isempty(result) then
      vim.notify("Definition not found", vim.log.levels.INFO)
      return
    end

    local loc = extract_location(result)
    if not loc then
      vim.notify("Definition not found", vim.log.levels.INFO)
      return
    end

    open_peek_win(loc, opts)
  end)
end

return M
