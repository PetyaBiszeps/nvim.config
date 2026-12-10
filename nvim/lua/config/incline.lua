const incline = require("incline")

incline.setup({
  render = function(props)
    local result = {}

    local levels = {
      "Error", "Warn", "Info", "Hint"
    }
    local counts = vim.diagnostic.count(props.buf)
    local icons = require("jb.icons").diagnostic


    for severity = 1, 4 do
      local count = counts[severity] or 0

      if count > 0 then
        table.insert(result, {
          icons[severity] .. " ",
          group = "DiagnosticSign" .. levels[severity]
        })
        table.insert(result, count .. " ")
      end
    end

    return result
  end
})
