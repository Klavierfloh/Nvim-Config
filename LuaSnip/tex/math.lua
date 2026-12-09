local helpers = require("luasnip-helper-funcs")
local get_visual = helpers.get_visual

local line_begin = require("luasnip.extras.expand_conditions").line_begin

return {
  -- hoch beliebig
  s(
    {
      trig = "rd",
      snippetType = "autosnippet",
      condition = helpers.tex_utils.in_mathzone,
      wordTrig = false,
      regTrig = true,
    },
    fmta("<>^{<>}", {
      f(function(_, snip)
        return snip.captures[3]
      end),
      i(1),
    }, { delimiter = "<>" })
  ),

  -- hoch 2
  s(
    {
      trig = "sr",
      snippetType = "autosnippet",
      condition = helpers.tex_utils.in_mathzone,
      wordTrig = false,
      regTrig = true,
    },
    fmta("<>^{2}", {
      f(function(_, snip)
        return snip.captures[3]
      end),
    }, { delimiter = "<>" })
  ),
  -- inverse
  s(
    {
      trig = "inv",
      snippetType = "autosnippet",
      condition = helpers.tex_utils.in_mathzone,
      wordTrig = false,
      regTrig = true,
    },
    fmta("<>^{-1}", {
      f(function(_, snip)
        return snip.captures[3]
      end),
    }, { delimiter = "<>" })
  ),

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
    })
  ),
  -- subscript 0
  s(
    { trig = "([%a%)%]%}])00", regTrig = true, wordTrig = false, snippetType = "autosnippet" },
    fmta("<>_{<>}", {
      f(function(_, snip)
        return snip.captures[1]
      end),
      t("0"),
    })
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
    {
      trig = "([^\\])log",
      condition = helpers.tex_utils.in_mathzone,
      snippetType = "autosnippet",
      wordTrig = true,
      regTrig = true,
    }, -- Context table, which controls snippet expansion
    fmta("<>\\log", {
      f(function(_, snip)
        return snip.captures[1]
      end),
    })
  ),
  s(
    { trig = "([^\\])exp", condition = helpers.tex_utils.in_mathzone, snippetType = "autosnippet", regTrig = true }, -- Context table, which controls snippet expansion
    fmta("<>\\exp", {
      f(function(_, snip)
        return snip.captures[1]
      end),
    })
  ),
  s(
    { trig = "([^\\])lg", condition = helpers.tex_utils.in_mathzone, snippetType = "autosnippet", regTrig = true }, -- Context table, which controls snippet expansion
    fmta("<>\\lg", {
      f(function(_, snip)
        return snip.captures[1]
      end),
    })
  ),
  s(
    { trig = "([^\\])ln", condition = helpers.tex_utils.in_mathzone, snippetType = "autosnippet", regTrig = true }, -- Context table, which controls snippet expansion
    fmta("<>\\ln", {
      f(function(_, snip)
        return snip.captures[1]
      end),
    })
  ),
  s(
    { trig = "conj", condition = helpers.tex_utils.in_mathzone, snippetType = "autosnippet", regTrig = true }, -- Context table, which controls snippet expansion
    fmta("<>^{*}", {
      f(function(_, snip)
        return snip.captures[1]
      end),
    })
  ),

  s("Re", t("\\mathrm{Re}")),
  s("Im", t("\\mathrm{Im}")),
  s(
    { trig = "bf" },
    fmta("\\mathbf{<>}", {
      i(1, "Text"),
    })
  ),

  s(
    { trig = "rm" },
    fmta("\\mathrm{<>}", {
      i(1, "Text"),
    })
  ),
  s(
    { trig = "([^\\])det", condition = helpers.tex_utils.in_mathzone, snippetType = "autosnippet", regTrig = true }, -- Context table, which controls snippet expansion
    fmta("<>\\det", {
      f(function(_, snip)
        return snip.captures[1]
      end),
    })
  ),

  s("trace", { t("\\mathrm{Tr}") }),

  s(
    { trig = "binn", condition = helpers.tex_utils.in_mathzone, snippetType = "autosnippet" },
    fmta("\\binom{<>}{<>}", { i(1), i(2) })
  ),
}
