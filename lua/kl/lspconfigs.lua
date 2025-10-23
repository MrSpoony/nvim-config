local utils = require("kl.utils")
local cmp_nvim_lsp = require("cmp_nvim_lsp")
local lspsignature = require("lsp_signature")

lspsignature.setup({})

local M = {}

M.on_attach = function(
	_, -- client,
	bufnr
)
	lspsignature.on_attach({
		bind = true,
		handler_opts = {
			border = "rounded",
		},
	}, bufnr)

	-- Enable completion triggered by <c-x><c-o>
	vim.api.nvim_buf_set_option(bufnr, "omnifunc", "v:lua.vim.lsp.omnifunc")
end

local capabilities = cmp_nvim_lsp.default_capabilities(vim.lsp.protocol.make_client_capabilities())

M.options = {
	on_attach = M.on_attach,
	capabilities = capabilities,
}

return M
