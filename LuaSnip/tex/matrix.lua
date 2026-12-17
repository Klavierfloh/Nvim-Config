local ls = require("luasnip")
local s = ls.snippet
local sn = ls.snippet_node
local t = ls.text_node
local i = ls.insert_node
local d = ls.dynamic_node

local function in_mathzone()
  return vim.fn["vimtex#syntax#in_mathzone"]() == 1
end

local function matrix(_, snip)
  local env = snip.captures[1] .. "matrix"
  local rows = tonumber(snip.captures[2])
  local cols = tonumber(snip.captures[3])

  local nodes = { t({ "\\begin{" .. env .. "}", "" }) }
  local jump = 1

  for row = 1, rows do
    table.insert(nodes, t("\t"))
    for col = 1, cols do
      table.insert(nodes, i(jump))
      jump = jump + 1
      if col < cols then
        table.insert(nodes, t(" & "))
      end
    end
    if row < rows then
      table.insert(nodes, t({ " \\\\", "" }))
    end
  end

  table.insert(nodes, t({ "", "\\end{" .. env .. "}" }))
  return sn(nil, nodes)
end

return {}, {
  s({
    trig = "([bBpvV]?)mat(%d)x(%d)",
    regTrig = true,
    name = "dynamic matrix",
    dscr = "[bBpvV]mat<rows>x<cols>",
  }, { d(1, matrix), i(0) }, { condition = in_mathzone }),
}
