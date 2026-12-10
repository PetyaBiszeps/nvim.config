local M = {}

function M.setup(ui2)
  local function style()
    local win = ui2.wins.cmd

    if not vim.api.nvim_win_is_valid(win) then
      return
    end

    local width = math.max(1, math.min(60, vim.o.columns - 4))

    vim.api.nvim_win_set_config(win, {
      relative = "editor",
      anchor = "NW",

      row = math.floor(vim.o.lines * 0.4),
      col = math.floor((vim.o.columns - width) / 2),

      width = width,
      border = "rounded",

      _cmdline_offset = 0
    })

    vim.wo[win].winhighlight =
      "Normal:NormalFloat,FloatBorder:FloatBorder"
  end

  vim.api.nvim_create_autocmd("FileType", {
    pattern = "cmd",
    callback = style
  })

  vim.api.nvim_create_autocmd("VimResized", {
    callback = style
  })

  style()
end

return M
