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
          auto_show = false,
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
