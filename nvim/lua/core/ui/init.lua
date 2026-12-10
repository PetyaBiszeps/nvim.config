const ui2 = require("vim._core.ui2")

ui2.enable({
  msg = {
    targets = "msg"
  }
})

-- Imports
require("core.ui.cmdline").setup(ui2)
