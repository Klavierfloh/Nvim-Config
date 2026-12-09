local helpers = require("luasnip-helper-funcs")
local get_visual = helpers.get_visual

local line_begin = require("luasnip.extras.expand_conditions").line_begin

return {

  --s({ "mk" }, fmta("$<>$", { i(1) }, { delimiters = "<>" })),
  s(
    { trig = "([^%a])mk", snippetType = "autosnippet", wordTrig = false, regTrig = true },
    fmta("<>$<>$", {
      f(function(_, snip)
        return snip.captures[1]
      end),
      d(1, get_visual),
    })
  ),
  s(
    { trig = "mk", condition = line_begin, wordTrig = false, regTrig = true, snippetType = "autosnippet" },
    fmta("<>$<>$", {
      f(function(_, snip)
        return snip.captures[1]
      end),
      d(1, get_visual),
    })
  ),

  s({ trig = "eq", dscr = "A LaTeX equation environment" }, {
    t({ -- using a table of strings for multiline text
      "\\begin{equation}",
      "    ",
    }),
    i(1),
    t({
      "",
      "\\end{equation}",
    }),
  }),

  s({ trig = "tt", dscr = "Expands 'tt' into '\texttt{}'" }, fmta("\\texttt{<>}", { i(1) })),

  s({ trig = "h1", dscr = "Top-level section", condition = line_begin }, fmta([[\section{<>}]], { i(1) })),
  s({ trig = "h2", dscr = "Top-level section", condition = line_begin }, fmta([[\subsection{<>}]], { i(1) })),
  s({ trig = "h3", dscr = "Top-level section", condition = line_begin }, fmta([[\subsubsection{<>}]], { i(1) })),

  -- Code for environment snippet in the above GIF
  s(
    { trig = "env", snippetType = "autosnippet" },
    fmta(
      [[
      \begin{<>}
          <>
      \end{<>}
    ]],
      {
        i(1),
        i(2),
        rep(1), -- this node repeats insert node i(1)
      }
    )
  ),

  s(
    { trig = "([^%a])ee", regTrig = true, wordTrig = false },
    fmta("<>e^{<>}", {
      f(function(_, snip)
        return snip.captures[1]
      end),
      d(1, get_visual),
    })
  ),
}
