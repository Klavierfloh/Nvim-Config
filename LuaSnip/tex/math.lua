local helpers = require("luasnip-helper-funcs")
local get_visual = helpers.get_visual

local line_begin = require("luasnip.extras.expand_conditions").line_begin

-- two functions for generation of tables, stolen from
-- https://github.com/L3MON4D3/LuaSnip/wiki/Cool-Snippets
table_node = function(args)
  local tabs = {}
  local count
  table = args[1][1]:gsub("%s", ""):gsub("|", "")
  count = table:len()
  for j = 1, count do
    local iNode
    iNode = i(j)
    tabs[2 * j - 1] = iNode
    if j ~= count then
      tabs[2 * j] = t(" & ")
    end
  end
  return sn(nil, tabs)
end
rec_table = function()
  return sn(nil, {
    c(1, {
      t({ "" }),
      sn(nil, { t({ "\\\\", "" }), d(1, table_node, { ai[1] }), d(2, rec_table, { ai[1] }) }),
    }),
  })
end

return {
  s("table", {
    t("\\begin{tabular}{"),
    i(1, "0"),
    t({ "}", "" }),
    d(2, table_node, { 1 }, {}),
    d(3, rec_table, { 1 }),
    t({ "", "\\end{tabular}" }),
  }),

  -- hoch beliebig
  s(
    {
      trig = "po",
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
      trig = "pz",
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

  s(
    {
      trig = "([%w]+)/",
      dscr = "Frac with one argument filled in",
      snippetType = "autosnippet",
      condition = helpers.tex_utils.in_mathzone,
      regTrig = true,
      wordTrig = false,
    },
    fmta("\\frac{<>}{<>}", { f(function(_, snip)
      return snip.captures[1]
    end), i(1) })
  ),

  s(
    { trig = "//", snippetType = "autosnippet", condition = helpers.tex_utils.in_mathzone },
    fmta("\\frac{<>}{<>}", { i(1), i(2) })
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

  -- lineare Algebra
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

  s(
    { trig = "hat", condition = helpers.tex_utils.in_mathzone, snippetType = "autosnippet" },
    fmta("\\hat{<>}", { i(1) })
  ),

  s(
    { trig = "bar", condition = helpers.tex_utils.in_mathzone, snippetType = "autosnippet" },
    fmta("\\bar{<>}", { i(1) })
  ),

  s(
    { trig = "dot", condition = helpers.tex_utils.in_mathzone, snippetType = "autosnippet" },
    fmta("\\dot{<>}", { i(1) })
  ),

  s(
    { trig = "ddot", condition = helpers.tex_utils.in_mathzone, snippetType = "autosnippet" },
    fmta("\\ddot{<>}", { i(1) })
  ),

  s(
    { trig = "tilde", condition = helpers.tex_utils.in_mathzone, snippetType = "autosnippet" },
    fmta("\\tilde{<>}", { i(1) })
  ),

  s(
    { trig = "und", condition = helpers.tex_utils.in_mathzone, snippetType = "autosnippet" },
    fmta("\\underline{<>}", { i(1) })
  ),

  s(
    { trig = "vec", condition = helpers.tex_utils.in_mathzone, snippetType = "autosnippet" },
    fmta("\\vec{<>}", { i(1) })
  ),

  s(
    {
      trig = "([%w]+)hat",
      condition = helpers.tex_utils.in_mathzone,
      snippetType = "autosnippet",
      wordTrig = false,
      regTrig = true,
    },
    fmta("\\hat{<><>}", {

      f(function(_, snip)
        return snip.captures[1]
      end),
      i(1),
    })
  ),

  s(
    {
      trig = "([%w]+)und",
      condition = helpers.tex_utils.in_mathzone,
      snippetType = "autosnippet",
      wordTrig = false,
      regTrig = true,
    },
    fmta("\\underline{<><>}", {

      f(function(_, snip)
        return snip.captures[1]
      end),
      i(1),
    })
  ),

  s(
    {
      trig = "([%w]+)tilde",
      condition = helpers.tex_utils.in_mathzone,
      snippetType = "autosnippet",
      wordTrig = false,
      regTrig = true,
    },
    fmta("\\tilde{<><>}", {

      f(function(_, snip)
        return snip.captures[1]
      end),
      i(1),
    })
  ),

  s(
    {
      trig = "([%w]+)bar",
      condition = helpers.tex_utils.in_mathzone,
      snippetType = "autosnippet",
      wordTrig = false,
      regTrig = true,
    },
    fmta("\\bar{<><>}", {

      f(function(_, snip)
        return snip.captures[1]
      end),
      i(1),
    })
  ),

  s(
    {
      trig = "([%w]+)dot",
      condition = helpers.tex_utils.in_mathzone,
      snippetType = "autosnippet",
      wordTrig = false,
      regTrig = true,
    },
    fmta("\\dot{<><>}", {

      f(function(_, snip)
        return snip.captures[1]
      end),
      i(1),
    })
  ),
  s(
    {
      trig = "([%w]+)ddot",
      condition = helpers.tex_utils.in_mathzone,
      snippetType = "autosnippet",
      wordTrig = false,
      regTrig = true,
    },
    fmta("\\ddot{<><>}", {

      f(function(_, snip)
        return snip.captures[1]
      end),
      i(1),
    })
  ),
  s({
    trig = "([%w]+)cdot",
    condition = helpers.tex_utils.in_mathzone,
    snippetType = "autosnippet",
    wordTrig = false,
    regTrig = true,
  }, t("\\cdot")),

  s(
    {
      trig = "([%w]+)vec",
      condition = helpers.tex_utils.in_mathzone,
      snippetType = "autosnippet",
      wordTrig = false,
      regTrig = true,
    },
    fmta("\\vec{<><>}", {

      f(function(_, snip)
        return snip.captures[1]
      end),
      i(1),
    })
  ),

  s({ trig = "mod", snippetType = "autosnippet", condition = helpers.tex_utils.in_mathzone }, fmta("|<>|", { i(1) })),
  s(
    { trig = "pmod", snippetType = "autosnippet", condition = helpers.tex_utils.in_mathzone },
    fmta("\\pmod{<>}", { i(1, "n") })
  ),

  s({ trig = "xii", snippetType = "autosnippet", condition = helpers.tex_utils.in_mathzone }, { t("x_{n}") }),
  s({ trig = "\\xii", snippetType = "autosnippet", condition = helpers.tex_utils.in_mathzone }, { t("x_{i}") }),
  s({ trig = "xjj", snippetType = "autosnippet", condition = helpers.tex_utils.in_mathzone }, { t("x_{j}") }),
  s({ trig = "xp1", snippetType = "autosnippet", condition = helpers.tex_utils.in_mathzone }, { t("x_{n+1}") }),
  s({ trig = "ynn", snippetType = "autosnippet", condition = helpers.tex_utils.in_mathzone }, { t("y_{n}") }),
  s({ trig = "ynn", snippetType = "autosnippet", condition = helpers.tex_utils.in_mathzone }, { t("y_{n}") }),
  s({ trig = "yii", snippetType = "autosnippet", condition = helpers.tex_utils.in_mathzone }, { t("y_{i}") }),
  s({ trig = "yjj", snippetType = "autosnippet", condition = helpers.tex_utils.in_mathzone }, { t("y_{j}") }),

  s({ trig = "ooo", snippetType = "autosnippet", condition = helpers.tex_utils.in_mathzone }, { t("\\infty") }),

  s(
    { trig = "sum", snippetType = "autosnippet", condition = helpers.tex_utils.in_mathzone },
    fmta("\\sum_{<>=<>}^{<>}", {
      i(1, "n"),
      i(2, "0"),
      i(3, "\\infty"),
    })
  ),

  s(
    { trig = "lim", snippetType = "autosnippet", condition = helpers.tex_utils.in_mathzone },
    fmta("\\lim_{<>\\to<>}", {
      i(1, "x"),
      i(2, "\\infty"),
    })
  ),

  s({ trig = "+-", snippetType = "autosnippet", condition = helpers.tex_utils.in_mathzone }, { t("\\pm") }),
  s({ trig = "-+", snippetType = "autosnippet", condition = helpers.tex_utils.in_mathzone }, { t("\\mp") }),
  s({ trig = "...", snippetType = "autosnippet", condition = helpers.tex_utils.in_mathzone }, { t("\\dots") }),
  s({ trig = "nabl", snippetType = "autosnippet", condition = helpers.tex_utils.in_mathzone }, { t("\\nabla") }),
  s({ trig = "xx", snippetType = "autosnippet", condition = helpers.tex_utils.in_mathzone }, { t("\\times") }),
  s({ trig = "**", snippetType = "autosnippet", condition = helpers.tex_utils.in_mathzone }, { t("\\cdot") }),
  s({ trig = "para", snippetType = "autosnippet", condition = helpers.tex_utils.in_mathzone }, { t("\\parallel") }),
  s({ trig = "deg", snippetType = "autosnippet", condition = helpers.tex_utils.in_mathzone }, { t("\\degree") }),

  s({ trig = "===", snippetType = "autosnippet", condition = helpers.tex_utils.in_mathzone }, { t("\\equiv") }),
  s({ trig = "!=", snippetType = "autosnippet", condition = helpers.tex_utils.in_mathzone }, { t("\\neg") }),
  s({ trig = ">=", snippetType = "autosnippet", condition = helpers.tex_utils.in_mathzone }, { t("\\geq") }),
  s({ trig = "<=", snippetType = "autosnippet", condition = helpers.tex_utils.in_mathzone }, { t("\\leq") }),
  s({ trig = ">>", snippetType = "autosnippet", condition = helpers.tex_utils.in_mathzone }, { t("\\gg") }),
  s({ trig = "<<", snippetType = "autosnippet", condition = helpers.tex_utils.in_mathzone }, { t("\\ll") }),
  s({ trig = "simm", snippetType = "autosnippet", condition = helpers.tex_utils.in_mathzone }, { t("\\sim") }),
  s({ trig = "sim=", snippetType = "autosnippet", condition = helpers.tex_utils.in_mathzone }, { t("\\simeq") }),
  s({ trig = "prop", snippetType = "autosnippet", condition = helpers.tex_utils.in_mathzone }, { t("\\propto") }),

  s(
    { trig = "<->", snippetType = "autosnippet", condition = helpers.tex_utils.in_mathzone },
    { t("\\Leftrightarrow") }
  ),
  s({ trig = "->", snippetType = "autosnippet", condition = helpers.tex_utils.in_mathzone }, { t("\\to") }),
  s({ trig = "!>", snippetType = "autosnippet", condition = helpers.tex_utils.in_mathzone }, { t("\\mapsto") }),
  s({ trig = "=>", snippetType = "autosnippet", condition = helpers.tex_utils.in_mathzone }, { t("\\Rightarrow") }),
  s({ trig = "=<", snippetType = "autosnippet", condition = helpers.tex_utils.in_mathzone }, { t("\\impliedby") }),

  s({ trig = "and", snippetType = "autosnippet", condition = helpers.tex_utils.in_mathzone }, { t("\\cap") }),
  s({ trig = "orr", snippetType = "autosnippet", condition = helpers.tex_utils.in_mathzone }, { t("\\cup") }),
  s({ trig = "inn", snippetType = "autosnippet", condition = helpers.tex_utils.in_mathzone }, { t("\\in") }),
  s({ trig = "notin", snippetType = "autosnippet", condition = helpers.tex_utils.in_mathzone }, { t("\\not\\in") }),
  s({ trig = "\\\\\\", snippetType = "autosnippet", condition = helpers.tex_utils.in_mathzone }, { t("\\setminus") }),
  s({ trig = "sub=", snippetType = "autosnippet", condition = helpers.tex_utils.in_mathzone }, { t("\\subseteq") }),
  s({ trig = "sup=", snippetType = "autosnippet", condition = helpers.tex_utils.in_mathzone }, { t("\\supseteq") }),
  s({ trig = "eset", snippetType = "autosnippet", condition = helpers.tex_utils.in_mathzone }, { t("\\emptyset") }),
  s(
    { trig = "set", snippetType = "autosnippet", condition = helpers.tex_utils.in_mathzone },
    { t("\\{"), i(1), t("\\}") }
  ),
  s(
    {
      trig = "(n?)exists",
      snippetType = "autosnippet",
      condition = helpers.tex_utils.in_mathzone,
      wordTrig = false,
      regTrig = false,
    },
    fmta("\\<>exists", {
      f(function(_, snip)
        if snip.captures[1] == "n" then
          return "n"
        else
          return ""
        end
      end),
    })
  ),
  s({ trig = "LL", snippetType = "autosnippet", condition = helpers.tex_utils.in_mathzone }, { t("\\mathcal{L}") }),
  s({ trig = "HH", snippetType = "autosnippet", condition = helpers.tex_utils.in_mathzone }, { t("\\mathcal{H}") }),
  s({ trig = "CC", snippetType = "autosnippet", condition = helpers.tex_utils.in_mathzone }, { t("\\mathbb{C}") }),
  s({ trig = "RR", snippetType = "autosnippet", condition = helpers.tex_utils.in_mathzone }, { t("\\mathbb{R}") }),
  s({ trig = "ZZ", snippetType = "autosnippet", condition = helpers.tex_utils.in_mathzone }, { t("\\mathbb{Z}") }),
  s({ trig = "NN", snippetType = "autosnippet", condition = helpers.tex_utils.in_mathzone }, { t("\\mathbb{N}") }),
  s({ trig = "QQ", snippetType = "autosnippet", condition = helpers.tex_utils.in_mathzone }, { t("\\mathbb{Q}") }),
  s({ trig = "KK", snippetType = "autosnippet", condition = helpers.tex_utils.in_mathzone }, { t("\\mathbb{K}") }),
  s({ trig = "BB", snippetType = "autosnippet", condition = helpers.tex_utils.in_mathzone }, { t("\\mathbb{B}") }),

  s(
    { trig = "part", name = "d/dx", snippetType = "autosnippet", condition = helpers.tex_utils.in_mathzone },
    fmta("\\frac{\\partial <>}{\\partial <>}", { i(1), i(2) })
  ),
  s(
    { trig = "ddx", name = "d/dx", snippetType = "autosnippet", condition = helpers.tex_utils.in_mathzone },
    fmta("\\frac{\\mathrm{d <>}}{\\mathrm{ <>}}", { i(1), i(2) })
  ),

  s({ trig = "lr", condition = helpers.tex_utils.in_mathzone }, fmta("\\left(<>\\right)", { i(1) })),
  s(
    { trig = "lr(", snippetType = "autosnippet", condition = helpers.tex_utils.in_mathzone },
    fmta("\\left(<>\\right)", { i(1) })
  ),
  s(
    { trig = "lr|", snippetType = "autosnippet", condition = helpers.tex_utils.in_mathzone },
    fmta("\\left|<>\\right|", { i(1) })
  ),
  s(
    { trig = "lr{", snippetType = "autosnippet", condition = helpers.tex_utils.in_mathzone },
    fmta("\\left\\{<>\\right\\}", { i(1) })
  ),
  s(
    { trig = "lr[", snippetType = "autosnippet", condition = helpers.tex_utils.in_mathzone },
    fmta("\\left[<>\\right]", { i(1) })
  ),
  s(
    { trig = "lra", snippetType = "autosnippet", condition = helpers.tex_utils.in_mathzone },
    fmt("\\left<{}\\right>", { i(1) })
  ),
  s(
    { trig = "lrb", snippetType = "autosnippet", condition = helpers.tex_utils.in_mathzone },
    fmta("\\left\\{<>\\right\\}", { i(1) })
  ),

  s({ trig = '""', snippetType = "autosnippet" }, fmta("\\text{<>}", { i(1) })),

  s(
    { trig = "([%s][%a])", dscr = "seingleLetter to MathMode", regTrig = true, wordTrig = false },
    fmta("$<>$ ", {

      f(function(_, snip)
        return snip.captures[1]
      end),
    })
  ),

  s(
    { trig = "([%a])", condition = line_begin, regTrig = true, wordTrig = false },
    fmta("$<>$ ", { f(function(_, snip)
      return snip.captures[1]
    end) })
  ),
  -- Beim Tippen von '(' direkt '()' einfügen; mit <Tab> dahinter springen
  vim.keymap.set("i", "(", function()
    vim.snippet.expand("(${1})${0}")
  end, { desc = "Klammerpaar mit Tab-Sprung heraus" }),

  -- Mit <Tab> zum nächsten Snippet-Platzhalter springen, sonst normales Tab
  vim.keymap.set({ "i", "s" }, "<Tab>", function()
    if vim.snippet.active({ direction = 1 }) then
      return "<Cmd>lua vim.snippet.jump(1)<CR>"
    else
      return "<Tab>"
    end
  end, { expr = true, silent = true, desc = "Snippet vorwärts oder Tab" }),
}
