local helpers = require("luasnip-helper-funcs")
local get_visual = helpers.get_visual

local line_begin = require("luasnip.extras.expand_conditions").line_begin

return {
  s(
    { trig = "([^%a])mk", snippetType = "autosnippet", wordTrig = false, regTrig = true },
    fmta("<>${}<>{}$", {
      f(function(_, snip)
        return snip.captures[1]
      end),
      d(1, get_visual),
    })
  ),
  s(
    { trig = "mk", condition = line_begin, wordTrig = false, regTrig = true, snippetType = "autosnippet" },
    fmta("<>${}<>{}$", {
      f(function(_, snip)
        return snip.captures[1]
      end),
      d(1, get_visual),
    })
  ),
  s({ trig = "(", wordTrig = false, snippetType = "autosnippet" }, { t("("), i(1), t(")") }),
  s({ trig = "[", wordTrig = false, snippetType = "autosnippet" }, { t("["), i(1), t("]") }),
  s({ trig = "{", wordTrig = false, snippetType = "autosnippet" }, { t("{"), i(1), t("}") }),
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
    { trig = "al*" },
    fmta(
      [[
      \begin{align*}
          <>
      \end{align*}
    ]],
      {
        i(1),
      }
    )
  ),
  s(
    { trig = "align" },
    fmta(
      [[
      \begin{align}
          <>
      \end{align}
    ]],
      {
        i(1),
      }
    )
  ),
}
