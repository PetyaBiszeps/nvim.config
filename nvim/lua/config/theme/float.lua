local M = {}

function M.setup()
  local normal = vim.api.nvim_get_hl(0, {
    name = "Normal",
    link = false
  })

  for _, name in ipairs({ "NormalFloat", "FloatTitle", "FloatBorder" }) do
    local hl = vim.api.nvim_get_hl(0, {
      name = name,
      link = false
    })
    hl.bg = normal.bg
    vim.api.nvim_set_hl(0, name, hl)
  end

  local background = vim.api.nvim_get_hl(0, {
    name = "NotifyBackground",
    link = false
  })
  background.bg = normal.bg
  vim.api.nvim_set_hl(0, "NotifyBackground", background)

  local border = vim.api.nvim_get_hl(0, {
    name = "FloatBorder",
    link = false
  })

  for _, level in ipairs({ "ERROR", "WARN", "INFO", "DEBUG", "TRACE" }) do
    for _, part in ipairs({ "Body", "Border" }) do
      local name = "Notify" .. level .. part
      local hl = vim.api.nvim_get_hl(0, {
        name = name,
        link = false
      })
      hl.bg = normal.bg
      if part == "Border" then
        hl.fg = border.fg
      end
      vim.api.nvim_set_hl(0, name, hl)
    end
  end
end

return M
