vim.g.neoformat_enabled_python = { "ruff" }

local biome_cfg = {
	exe = "biome",
	args = {
		"check",
		"--write",
		"--unsafe",
		"--formatter-enabled=true",
		"--linter-enabled=true",
		"--assist-enabled=true",
		"--stdin-file-path",
		"%:p",
	},
	stdin = 1,
}

-- only do this if there is a biome.json configuration file
local cwd = vim.fn.getcwd()
if vim.fn.filereadable(cwd .. "/biome.json") ~= 0 or vim.fn.filereadable(cwd .. "/.biome.json") ~= 0 then
	vim.g.neoformat_enabled_javascript = { "mybiome" }
	vim.g.neoformat_enabled_typescript = { "mybiome" }
	vim.g.neoformat_enabled_javascriptreact = { "mybiome" }
	vim.g.neoformat_enabled_typescriptreact = { "mybiome" }
	vim.g.neoformat_javascript_mybiome = biome_cfg
	vim.g.neoformat_typescript_mybiome = biome_cfg
	vim.g.neoformat_javascriptreact_mybiome = biome_cfg
	vim.g.neoformat_typescriptreact_mybiome = biome_cfg
else
	vim.g.neoformat_enabled_javascript = { "prettier" }
	vim.g.neoformat_enabled_typescript = { "prettier" }
	vim.g.neoformat_enabled_javascriptreact = { "prettier" }
	vim.g.neoformat_enabled_typescriptreact = { "prettier" }
end

local ext_to_lang = {
	py = "python",
	lua = "lua",
	rs = "rust",

	js = "javascript",
	ts = "javascript",
	tsx = "javascript",
	jsx = "javascript",
}

local function format()
	local buf = vim.api.nvim_get_current_buf()
	local name = vim.api.nvim_buf_get_name(buf)
	local ext = name:match("%.(%w+)$")
	local lang = ext_to_lang[ext] or ext
	local key = "neoformat_enabled_" .. lang
	if vim.g[key] then
		vim.cmd("Neoformat")
		return
	else
		vim.lsp.buf.format()
	end
end

vim.keymap.set("n", "<leader>fo", format, { desc = "Format buf with Neoformat or ls" })

return format
