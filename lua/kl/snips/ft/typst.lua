local utils = require("kl.snips")
local ls = require("luasnip")
local s = utils.snippet
local sn = ls.snippet_node
local isn = ls.indent_snippet_node
local t = ls.text_node
local i = ls.insert_node
local f = ls.function_node
local c = ls.choice_node
local d = ls.dynamic_node
local r = ls.restore_node
local events = require("luasnip.util.events")
local ai = require("luasnip.nodes.absolute_indexer")
local fmt = require("luasnip.extras.fmt").fmt
local lambda = require("luasnip.extras").l
local b = utils.b
local w = utils.w

ls.add_snippets("typst", {
	w("mk", {
		"$",
		i(1),
		"$",
	}),
	w("dm", {
		t({ "$", "" }),
		i(1),
		t({ "", "$" }),
		i(0),
	}),
}, { type = "autosnippets" })
