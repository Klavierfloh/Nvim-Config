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

  s({ trig = "@a", snippetType = "autosnippet" }, { t("\\alpha") }),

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
  -- \frac

  s(
    {
      trig = "ff",
      dscr = "Expands 'ff' into '\frac{}{}' aber nur in Mathe",
      snippetType = "autosnippet",
      condition = helpers.tex_utils.in_mathzone,
    },
    fmta("\\frac{<>}{<>}", {
      i(1),
      i(2),
    }
)
  ),

  -- Root
  s(
    {
      trig = "sq",
      dscr = "Expand 'sq' into '\\sqrt{}' in math mode",
      snippetType = "autosnippet",
      condition = helpers.tex_utils.in_mathzone,
      wordTrig = false,
      regTrig = false,
    },
    fmta("\\sqrt{<>}", {
      i(1),
    }, { deilimiters = "<>" })
  ),

  -- A subscript snippet
  s(
    {
      trig = "([%a%)%]%}])_",
      condition = helpers.tex_utils.in_mathzone,
      regTrig = true,
      wordTrig = false,
      snippetType = "autosnippet",
    },
    fmta("<>_{<>}", {
      f(function(_, snip)
        return snip.captures[1]
      end),
      i(1),
    })
  ),

  s(
    { trig = "([%a%)%]%}])00", regTrig = true, wordTrig = false, snippetType = "autosnippet" },
    fmta("<>_{<>}", {
      f(function(_, snip)
        return snip.captures[1]
      end),
      t("0"),
    })
  ),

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
