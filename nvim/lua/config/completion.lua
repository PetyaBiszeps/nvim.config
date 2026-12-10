const blink = require("blink.cmp")

blink.setup({
  keymap = {
    preset = "default",

    ["<Tab>"] = {
      "select_and_accept",
      "snippet_forward",
      "fallback"
    },

    ["<S-Tab>"] = {
      "snippet_backward",
      "fallback"
    },

    ["<CR>"] = {
      "select_and_accept",
      "fallback"
    }
  },

  completion = {
    documentation = {
      auto_show = false
    },

    menu = {
      border = "rounded",

      cmdline_position = function()
        local win = require("vim._core.ui2").wins.cmd

        if vim.api.nvim_win_is_valid(win) then
          local pos = vim.fn.screenpos(win, 1, 1)

          if pos.row > 0 then
            return { pos.row - 1, pos.col - 1 }
          end
        end

        return { vim.o.lines - 1, 0 }
      end,

      winhighlight = table.concat({
        "Normal:NormalFloat", "FloatBorder:FloatBorder", "CursorLine:PmenuSel",
        "Search:None", "CurSearch:None"
      }, ",")
    }
  },

  sources = {
    default = {
      "lsp", "path", "snippets", "buffer"
    }
  },

  cmdline = {
    completion = {
      menu = {
        auto_show = true
      }
    }
  }
})
