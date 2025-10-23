if IsMac then
	vim.fn.setenv("MACOSX_DEPLOYMENT_TARGET", "10.15")
	vim.fn.setenv("OPENSSL_DIR", "/usr/local/opt/openssl")
end

-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
	local lazyrepo = "https://github.com/folke/lazy.nvim.git"
	local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
	if vim.v.shell_error ~= 0 then
		vim.api.nvim_echo({
			{ "Failed to clone lazy.nvim:\n", "ErrorMsg" },
			{ out, "WarningMsg" },
			{ "\nPress any key to exit..." },
		}, true, {})
		vim.fn.getchar()
		os.exit(1)
	end
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
	"nvim-lua/plenary.nvim",
	{
		"rcarriga/nvim-notify",
		lazy = true,
		dependencies = { "yamatsum/nvim-web-nonicons" },
	},

	-- Really useful
	{
		"mbbill/undotree",
		keys = {
			{ "<leader>u", "<cmd>UndotreeToggle<CR>" },
		},
		lazy = true,
	},

	-- UI
	-- Themes:
	{ "Mofiqul/dracula.nvim", lazy = true },
	{ "folke/tokyonight.nvim", lazy = true },
	{ "marko-cerovac/material.nvim", lazy = true },
	{ "navarasu/onedark.nvim", lazy = true },
	{ "sainnhe/gruvbox-material", lazy = true },
	{ "ellisonleao/gruvbox.nvim", lazy = true },
	{ "shaunsingh/nord.nvim", lazy = true },
	{ "rafamadriz/neon", lazy = true },
	{ "projekt0n/github-nvim-theme", lazy = true },
	{ "catppuccin/nvim", name = "catppuccin", lazy = true },
	{ "EdenEast/nightfox.nvim", lazy = true },

	{ "elubow/cql-vim" },

	{ "nvim-lualine/lualine.nvim", lazy = true },
	{ "stevearc/dressing.nvim", lazy = true },
	"voldikss/vim-floaterm",
	"kyazdani42/nvim-web-devicons",
	{
		"yamatsum/nvim-web-nonicons",
		dependencies = { "kyazdani42/nvim-web-devicons" },
	},
	"neovide/neovide",

	{
		"3rd/image.nvim",
		opts = {
			integrations = {
				markdown = {
					filetypes = { "markdown" },
				},
			},
		},
	},

	-- Treesitter
	{
		"nvim-treesitter/nvim-treesitter",
		build = ":TSUpdate",
		dependencies = {
			{ "nvim-treesitter/nvim-treesitter-context" },
			{
				"nvim-treesitter/playground",
				cmd = "TSPlaygroundToggle",
				lazy = true,
			},
			{ "nvim-treesitter/nvim-treesitter-textobjects" },
			{ "windwp/nvim-ts-autotag" },
		},
	},

	-- Telescope
	{
		"nvim-telescope/telescope.nvim",
		dependencies = { "nvim-lua/plenary.nvim", "nvim-treesitter/nvim-treesitter" },
	},
	{
		"nvim-telescope/telescope-file-browser.nvim",
		dependencies = { "nvim-telescope/telescope.nvim" },
	},

	{
		"stevearc/oil.nvim",
		opts = {
			delete_to_trash = true,
		},
		lazy = false,
	},

	-- Other stuff
	"tpope/vim-repeat",
	"tpope/vim-abolish",
	"tpope/vim-surround",
	{
		"windwp/nvim-autopairs",
		lazy = true,
		opts = {
			disable_in_macro = true,
			disable_in_visualblock = true,
			check_ts = true,
		},
	},
	"dhruvasagar/vim-table-mode",
	{
		"aserowy/tmux.nvim",
		opts = {
			copy_sync = {
				enable = true,
				redirect_to_clipboard = true,
				sync_clipboard = true,
				sync_unnamed = true,
			},
			navigation = {
				cycle_navigation = true,
				enable_default_keybindings = true,
			},
			resize = {
				enable_default_keybindings = true,
			},
		},
		keys = {
			{
				"<Up>",
				function()
					require("tmux").resize_top()
				end,
			},
			{
				"<Down>",
				function()
					require("tmux").resize_bottom()
				end,
			},
			{
				"<Left>",
				function()
					require("tmux").resize_left()
				end,
			},
			{
				"<Right>",
				function()
					require("tmux").resize_right()
				end,
			},
			{
				"<M-j>",
				function()
					require("tmux").resize_top()
				end,
			},
			{
				"<M-k>",
				function()
					require("tmux").resize_bottom()
				end,
			},
			{
				"<M-h>",
				function()
					require("tmux").resize_left()
				end,
			},
			{
				"<M-l>",
				function()
					require("tmux").resize_right()
				end,
			},
			{
				"<C-j>",
				function()
					require("tmux").move_top()
				end,
			},
			{
				"<C-k>",
				function()
					require("tmux").move_bottom()
				end,
			},
			{
				"<C-h>",
				function()
					require("tmux").move_left()
				end,
			},
			{
				"<C-l>",
				function()
					require("tmux").move_right()
				end,
			},
			{
				"∆",
				function()
					require("tmux").resize_top()
				end,
			},
			{
				"˚",
				function()
					require("tmux").resize_bottom()
				end,
			},
			{
				"˙",
				function()
					require("tmux").resize_left()
				end,
			},
			{
				"¬",
				function()
					require("tmux").resize_right()
				end,
			},
		},
		lazy = true,
	},
	{ "ckarnell/Antonys-macro-repeater", event = "RecordingEnter" },
	{
		"ThePrimeagen/harpoon",
		keys = {
			{
				"<leader>a",
				function()
					require("harpoon.mark").add_file()
				end,
			},
			{
				"<leader>h",
				function()
					require("harpoon.ui").toggle_quick_menu()
				end,
			},
			{
				"<leader>n",
				function()
					require("harpoon.ui").nav_file(1)
				end,
			},
			{
				"<leader>e",
				function()
					require("harpoon.ui").nav_file(2)
				end,
			},
			{
				"<leader>i",
				function()
					require("harpoon.ui").nav_file(3)
				end,
			},
			{
				"<leader>o",
				function()
					require("harpoon.ui").nav_file(4)
				end,
			},
			{
				"<leader>k",
				function()
					require("harpoon.ui").nav_file(5)
				end,
			},
			{
				"<leader>m",
				function()
					require("harpoon.ui").nav_file(6)
				end,
			},
			{
				"<leader>,",
				function()
					require("harpoon.ui").nav_file(7)
				end,
			},
			{
				"<leader>.",
				function()
					require("harpoon.ui").nav_file(8)
				end,
			},
			{
				"<leader>/",
				function()
					require("harpoon.ui").nav_file(9)
				end,
			},
		},
		dependencies = { "nvim-lua/plenary.nvim" },
		lazy = true,
	},
	"gpanders/editorconfig.nvim",

	-- New "Verbs"
	{
		"numToStr/Comment.nvim",
		opts = {
			toggler = {
				line = "gcc",
				block = "gbc",
			},
			opleader = {
				line = "gc",
				block = "gb",
			},
			extra = {
				above = "gcO",
				below = "gco",
				eol = "gcA",
			},
			mappings = {
				basic = true,
				extra = true,
				extended = false,
			},
		},
		lazy = true,
		keys = {
			{ "gcc" },
			{ "gbc" },

			{ "gc", mode = "x" },
			{ "gbc", mode = "x" },

			{ "gc0" },
			{ "gco" },
			{ "gcA" },
		},
	},
	{
		"gbprod/substitute.nvim",
		opts = {
			highlight_substituted_text = {
				enabled = false,
				timer = 500,
			},
		},
		lazy = true,
		keys = {
			{
				"s",
				function()
					require("substitute").operator()
				end,
				noremap = false,
			},
			{
				"ss",
				function()
					require("substitute").line()
				end,
				noremap = false,
			},
			{
				"S",
				function()
					require("substitute").eol()
				end,
				noremap = false,
			},
			{
				"s",
				function()
					require("substitute").visual()
				end,
				mode = "x",
				noremap = false,
			},

			{
				"<leader>s",
				function()
					require("substitute").operator({ register = "+" })
				end,
				noremap = false,
			},
			{
				"<leader>ss",
				function()
					require("substitute").line({ register = "+" })
				end,
				noremap = false,
			},
			{
				"<leader>S",
				function()
					require("substitute").eol({ register = "+" })
				end,
				noremap = false,
			},
			{
				"<leader>s",
				function()
					require("substitute").visual({ register = "+" })
				end,
				mode = "x",
				noremap = false,
			},
		},
	},
	{
		"Vonr/align.nvim",
		branch = "v2",
		lazy = true,
		init = function()
			local NS = { noremap = true, silent = true }

			-- Aligns to 1 character
			vim.keymap.set("x", "aa", function()
				require("align").align_to_char({
					length = 1,
				})
			end, NS)

			-- Aligns to 2 characters with previews
			vim.keymap.set("x", "ad", function()
				require("align").align_to_char({
					preview = true,
					length = 2,
				})
			end, NS)

			-- Aligns to a string with previews
			vim.keymap.set("x", "aw", function()
				require("align").align_to_string({
					preview = true,
					regex = false,
				})
			end, NS)

			-- Aligns to a Vim regex with previews
			vim.keymap.set("x", "ar", function()
				require("align").align_to_string({
					preview = true,
					regex = true,
				})
			end, NS)

			-- Example gawip to align a paragraph to a string with previews
			vim.keymap.set("n", "gaw", function()
				local a = require("align")
				a.operator(a.align_to_string, {
					regex = false,
					preview = true,
				})
			end, NS)

			-- Example gaaip to align a paragraph to 1 character
			vim.keymap.set("n", "gaa", function()
				local a = require("align")
				a.operator(a.align_to_char)
			end, NS)
		end,
	},

	-- New "Nouns"
	{
		"kana/vim-textobj-entire",
		dependencies = { "kana/vim-textobj-user" },
		event = "BufEnter",
	},
	"wellle/targets.vim",

	-- LSP stuff
	"neovim/nvim-lspconfig",
	{ "williamboman/mason.nvim", config = true },
	{ "ray-x/lsp_signature.nvim", lazy = true },
	{
		"hrsh7th/nvim-cmp",
		event = "InsertEnter",
		dependencies = {
			"hrsh7th/cmp-nvim-lsp",
			"hrsh7th/cmp-buffer",
			"hrsh7th/cmp-path",
			"hrsh7th/cmp-cmdline",
			"hrsh7th/cmp-nvim-lua",
			{
				"saadparwaiz1/cmp_luasnip",
				dependencies = { "L3MON4D3/LuaSnip" },
			},
		},
	},

	{ "zbirenbaum/copilot.lua" },
	{
		"CopilotC-Nvim/CopilotChat.nvim",
		dependencies = {
			{ "nvim-lua/plenary.nvim" },
		},
		build = "make tiktoken",
		opts = {
			-- See Configuration section for options
		},
	},

	"nvimtools/none-ls.nvim",

	"lervag/vimtex",
	{
		"akinsho/flutter-tools.nvim",
		lazy = false,
		dependencies = {
			"nvim-lua/plenary.nvim",
		},
		config = true,
	},

	{
		"iamcco/markdown-preview.nvim",
		cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
		build = "cd app && npm install",
		init = function()
			vim.g.mkdp_filetypes = { "markdown" }
		end,
		ft = { "markdown" },
	},
	"mfussenegger/nvim-dap",
	{
		"rcarriga/nvim-dap-ui",
		dependencies = {
			"mfussenegger/nvim-dap",
			"nvim-neotest/nvim-nio",
		},
		lazy = true,
		config = true,
	},
	{ "sbdchd/neoformat" },
	{
		"leoluz/nvim-dap-go",
		opts = {
			dap_configurations = {
				{
					name = "Attach to dap server",
					type = "go",
					debugAdapter = "dlv-dap",
					request = "attach",
					mode = "remote",
					host = "127.0.0.1",
					port = "2345",
					substitutePath = {
						{
							from = "${workspaceFolder}",
							to = "/app",
						},
						{
							from = "${env:GOPATH}/pkg",
							to = "/go/pkg",
						},
					},
				},
			},
		},
	},

	-- Git
	{
		"lewis6991/gitsigns.nvim",
		cmd = "Gitsigns",
		opts = {
			watch_gitdir = {
				interval = 500,
			},
			attach_to_untracked = true,
			current_line_blame = false,
			current_line_blame_opts = {
				virt_text = true,
				virt_text_pos = "eol",
				delay = 1000,
				ignore_whitespace = false,
			},
			-- current_line_blame_formatter = " ﳑ <author>, <author_time:%Y-%m-%d> - <summary>",
		},
		keys = {
			{ "<leader>ga", "<cmd>!git fetch --all<CR>" },
			{ "<leader>gt", "<cmd>FloatermNew lazygit<CR>" },
			{
				"]g",
				function()
					require("gitsigns").next_hunk()
				end,
			},
			{
				"[g",
				function()
					require("gitsigns").prev_hunk()
				end,
			},
		},
	},
	"rhysd/committia.vim",

	-- Snippets
	{
		"L3MON4D3/LuaSnip",
		lazy = true,
		version = "v2.*",
		build = "make install_jsregexp",
	},
	{
		"rafamadriz/friendly-snippets",
		lazy = true,
	},

	{ "vuciv/golf" },

	{
		"chomosuke/typst-preview.nvim",
		lazy = false, -- or ft = 'typst'
		version = "1.*",
		opts = {}, -- lazy.nvim will implicitly calls `setup {}`
	},

	-- Own plugin
	-- { dir = "~/code/vim/plugins/soicode.vim" },
	{
		dir = "~/code/lua/soicode.nvim",
		opts = {
			debug = true,
		},
	},
	-- {
	--     dir = "~/code/lua/typst-math-nvim",
	--     opts = {
	--         -- debug = true,
	--     },
	-- }
})
