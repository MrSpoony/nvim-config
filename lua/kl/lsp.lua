local status, lspconfig = pcall(require, "lspconfig")
if not status then
	return
end
local ok, mason_registry = pcall(require, "mason-registry")
-- if not ok then return end
local cmp = require("cmp")
local cmp_autopairs = require("nvim-autopairs.completion.cmp")
-- local copilot_suggestion = require("copilot.suggestion")
local ls = require("luasnip")

local options = require("kl.lspconfigs").options

local lsp_servers = {
	lua_ls = {
		settings = {
			Lua = {
				diagnostics = {
					globals = { "vim" },
					disable = { "different-requires" },
				},
			},
		},
	},
	bashls = {},
	rust_analyzer = {
		settings = {
			["rust-analyzer"] = {
				-- rustfmt = {
				--     overrideCommand = { "leptosfmt", "--stdin", "--rustfmt" },
				--     overrideSave = true,
				-- },
				checkOnSave = {
					command = "clippy",
				},
			},
			cargo = {
				features = { "all" },
			},
		},
	},
	-- htmx = {},
	gleam = {},
	eslint = {
		-- settings = {
		-- 	format = { enable = true },
		-- },
		capabilities = {
			textDocument = {
				formatting = false,
				rangeFormatting = false,
			},
		},
	},
	ts_ls = {
		capabilities = {
			textDocument = {
				formatting = false,
				rangeFormatting = false,
			},
		},
	},
	prismals = {},
	angularls = {
		-- cmd = {
		--     'ngserver',
		--     '--stdio',
		--     '--tsProbeLocations',
		--     table.concat({
		--         mason_registry.get_package('angular-language-server'):get_install_path(),
		--         mason_registry.get_package('angular-language-server'):get_install_path() ..
		--         '/node_modules/@angular/language-server',
		--         mason_registry.get_package('angular-language-server'):get_install_path() ..
		--         '/node_modules/@angular/language-service',
		--         vim.uv.cwd(),
		--     }, ','),
		--     '--ngProbeLocations',
		--     table.concat({
		--         mason_registry.get_package('angular-language-server'):get_install_path(),
		--         mason_registry.get_package('angular-language-server'):get_install_path() ..
		--         '/node_modules/@angular/language-server',
		--         mason_registry.get_package('angular-language-server'):get_install_path() ..
		--         '/node_modules/@angular/language-service',
		--         vim.uv.cwd(),
		--     }, ','),
		--
		-- }

		capabilities = {
			textDocument = {
				formatting = false,
				rangeFormatting = false,
			},
		},
	},
	dartls = {},
	gopls = {
		settings = {
			gopls = {
				analyses = {
					unusedparams = true,
				},
				staticcheck = true,
				gofumpt = true,
			},
		},
	},
	templ = {},
	pyright = {},
	tinymist = {
		-- offset_encoding = "utf-8",
		single_file_support = true,
		root_dir = function()
			return vim.fn.getcwd()
		end,
		settings = {
			formatterMode = "typstyle",
			formatterPrintWidth = 100,
		},
	},
	html = {
		capabilities = {
			textDocument = {
				formatting = false,
				rangeFormatting = false,
			},
		},
	},
	emmet_language_server = {
		filetypes = { "html", "typescriptreact", "javascriptreact", "css", "sass", "scss", "less", "vue" },
	},
	biome = {
		capabilities = vim.empty_dict(),
		--       {
		-- 	textDocument = {
		-- 		formatting = false,
		-- 		rangeFormatting = false,
		-- 	},
		-- },
	},
	yamlls = {},
	jsonls = {},
	["gitlab_ci_ls"] = {},
	tailwindcss = {
		filetypes = { "html", "javascript", "typescript", "rust", "typescriptreact", "javascriptreact" },
	},
	-- clangd = {
	--     filetypes = { "c", "cpp" },
	--     cmd = {
	--         'clangd',
	--         '--background-index',
	--         '--enable-config',
	--     },
	--     capabilities = { offsetEncoding = { "utf-16" } },
	-- },
	jdtls = {},
	kotlin_language_server = {},
	hls = {
		root_dir = vim.loop.cwd,
		settings = {
			rootMarkers = { "./git/" },
		},
	},
}

for server, config in pairs(lsp_servers) do
	lspconfig[server].setup(vim.tbl_deep_extend("force", options, config))
end

local root_files = { ".git", "main.typ" }
local paths = vim.fs.find(root_files, { stop = vim.env.HOME })
local root_dir = vim.fs.dirname(paths[1])

-- if root_dir then
--     vim.lsp.start({
--         cmd = { 'typst-languagetool-lsp' },
--         filetype = { 'typst' },
--         root_dir = root_dir,
--         init_options = {
--             backend = "bundle", -- "bundle" | "jar" | "server"
--             -- jar_location = "path/to/jar/location"
--             -- host = "http://127.0.0.1",
--             -- port = "8081",
--             root = root_dir,
--             main = vim.fs.find("main.typ", { stop = vim.env.HOME })[1],
--             languages = { de = "de-DE", en = "en-US" }
--         },
--     })
-- end

local compare = cmp.config.compare
cmp.setup({
	snippet = {
		expand = function(args)
			ls.lsp_expand(args.body)
		end,
	},
	window = {
		completion = cmp.config.window.bordered(),
		documentation = cmp.config.window.bordered(),
	},
	completion = {
		get_trigger_characters = function(trigger_characters)
			return vim.tbl_filter(function(char)
				return char ~= " "
			end, trigger_characters)
		end,
	},
	mapping = {
		["<C-u>"] = cmp.mapping.scroll_docs(-4),
		["<C-d>"] = cmp.mapping.scroll_docs(4),
		["<C-q>"] = cmp.mapping.close(),
		["<C-i>"] = cmp.mapping(ls.expand_or_jump),
		["<c-y>"] = cmp.mapping(
			cmp.mapping.confirm({
				behavior = cmp.ConfirmBehavior.Insert,
				select = true,
			}),
			{ "i", "c" }
		),
		["<c-f>"] = cmp.mapping.confirm({
			behavior = cmp.ConfirmBehavior.Replace,
			select = true,
		}),
		["<CR>"] = cmp.mapping({
			i = cmp.mapping.confirm({
				behavior = cmp.ConfirmBehavior.Replace,
				select = false,
			}),
			c = cmp.mapping.confirm({
				behavior = cmp.ConfirmBehavior.Replace,
				select = false,
			}),
		}),
		["<c-space>"] = cmp.mapping({
			i = cmp.mapping.complete(),
			c = function()
				if cmp.visible() then
					if not cmp.confirm({ select = true }) then
						return
					end
				else
					cmp.complete()
				end
			end,
		}),
		["<c-e>"] = cmp.mapping({
			i = cmp.mapping.complete(),
			c = function()
				if cmp.visible() then
					if not cmp.confirm({ select = true }) then
						return
					end
				else
					cmp.complete()
				end
			end,
		}),
		["<C-n>"] = vim.schedule_wrap(function(fallback)
			if cmp.visible() then
				cmp.select_next_item({ behavior = cmp.SelectBehavior.Select })
				-- elseif copilot_suggestion.is_visible() then
				--     copilot_suggestion.next()
			else
				fallback()
			end
		end),
		["<C-p>"] = vim.schedule_wrap(function(fallback)
			if cmp.visible() then
				cmp.select_prev_item({ behavior = cmp.SelectBehavior.Select })
				-- elseif copilot_suggestion.is_visible() then
				--     copilot_suggestion.prev()
			else
				fallback()
			end
		end),
	},
	sources = {
		{ name = "luasnip" },
		-- { name = "copilot" },
		{ name = "codeium" },
		{ name = "nvim_lsp" },
		{ name = "path" },
		{ name = "nvim_lua" },
		{ name = "buffer" },
	},
	sorting = {
		priority_weight = 2,
		comparators = {
			compare.offset,
			compare.exact,
			compare.score,
			compare.recently_used,
			compare.locality,
			compare.kind,
			compare.sort_text,
			compare.length,
			compare.order,
		},
	},
})

cmp.event:on(
	"confirm_done",
	cmp_autopairs.on_confirm_done({
		map_char = { tex = "" },
	})
)

cmp.setup.filetype("gitcommit", {
	source = cmp.config.sources({
		{ name = "cmp_git" },
	}, {
		{ name = "buffer" },
	}),
})

cmp.setup.cmdline("/", {
	mapping = cmp.mapping.preset.cmdline(),
	sources = {
		{ name = "buffer" },
	},
})

-- Use cmdline & path source for ":" (if you enabled `native_menu`, this won"t work anymore).
cmp.setup.cmdline(":", {
	mapping = cmp.mapping.preset.cmdline(),
	sources = cmp.config.sources({
		{ name = "path" },
	}, {
		{ name = "cmdline", keyword_pattern = [=[[^[:blank:]\!]*]=], keyword_length = 3 },
	}),
})

Nnoremap("<leader>xx", vim.cmd.Trouble)

local has_biome = function()
	local root = vim.fn.getcwd()
	return vim.fn.filereadable(root .. "/biome.json") == 1 or vim.fn.filereadable(root .. "/biome.jsonc") == 1
end

local null_ls = require("null-ls")
null_ls.setup({
	sources = {
		null_ls.builtins.formatting.stylua,
		null_ls.builtins.formatting.pg_format,
		null_ls.builtins.formatting.goimports,
		null_ls.builtins.formatting.typstyle,
		null_ls.builtins.formatting.yamlfmt,

		null_ls.builtins.diagnostics.golangci_lint,
		null_ls.builtins.diagnostics.cppcheck,
		null_ls.builtins.diagnostics.commitlint,

		null_ls.builtins.code_actions.refactoring,
		null_ls.builtins.code_actions.gitsigns,

		null_ls.builtins.completion.spell,
	},
})
