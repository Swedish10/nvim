require('mason').setup()
require('mason-lspconfig').setup({
	automatic_enable = false,
})
require('plugins.lsp.lspconfigs')
