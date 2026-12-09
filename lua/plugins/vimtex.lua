return {
  "lervag/vimtex",
  lazy = false, -- we don't want to lazy load VimTeX
  tag = "v2.17", -- uncomment to pin to a specific release
  init = function()
    -- Set latexmk options for shell-escape, etc.
    vim.g.vimtex_compiler_latexmk = {
      executable = "latexmk",
      options = {
        "-pdf",
        "-synctex=1",
        "-file-line-error",
        "-interaction=nonstopmode",
        "-quiet",
      },
    }

    -- VimTeX configuration goes here, e.g.
    vim.g.vimtex_view_method = "zathura"
  end,
}
