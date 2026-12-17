vim.keymap.set("i", "<C-CR>", function()
  -- also matches align*
  local pos = vim.fn["vimtex#env#is_inside"]("align")
  if pos[1] > 0 then
    return " \\\\<CR>" -- types " \\" and then Enter
  end
  return "<CR>"
end, { buffer = true, expr = true, desc = "LaTeX line break in align" })
