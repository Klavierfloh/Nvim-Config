local function tabout()
  local row, col = unpack(vim.api.nvim_win_get_cursor(0))
  local rest = vim.api.nvim_get_current_line():sub(col + 1)
  local closers = {
    "\\right)",
    "\\right]",
    "\\right\\}",
    "\\rangle",
    "\\}",
    ")",
    "}",
    "]",
    '"',
    "'",
    "$",
  }
  for _, c in ipairs(closers) do
    if vim.startswith(rest, c) then
      vim.schedule(function()
        vim.api.nvim_win_set_cursor(0, { row, col + #c })
      end)
      return true
    end
  end
end

return {
  { "radamadriz/friendly-snippets", enabled = false },

  {
    "saghen/blink.cmp",
    opts = {
      snippets = {
        preset = "default",
      },

      completion = {
        ghost_text = { enabled = false },

        menu = {
          auto_show = true,
        },
      },

      cmdline = {
        completion = {
          ghost_text = { enabled = false },
          menu = { auto_show = true },
        },
      },

      keymap = {
        preset = "enter",

        ["<C-space>"] = { "show", "show_documentation", "hide_documentation" },
        ["<C-y>"] = { "select_and_accept" },
      },
      sources = {
        default = { "lsp", "path", "buffer" },
      },
    },
  },
}
