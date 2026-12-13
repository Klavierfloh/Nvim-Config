return {
  "sonv/latex-preview.nvim",
  dependencies = {
    { "folke/snacks.nvim", opts = { image = { enabled = true } } },
  },
  ft = { "tex", "latex", "markdown", "rmd", "quarto" },
  opts = {
    setup_keymap = true, -- <leader>ih: inspect here
    hover = { auto_open = false }, -- open previews with the keymap
    cache = true, -- reuse saved-buffer renders across sessions
    cache_dir = "aux", -- <buffer-directory>/aux/latex-preview-cache/
  },
}
