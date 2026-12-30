return {
	"folke/lazydev.nvim",
	ft = "lua", -- Only load on lua files
	opts = {
		library = {
			-- Load nvim-lspconfig's generated types for `lspconfig.settings.*` annotations.
			{ path = "nvim-lspconfig/lua/lspconfig/types/lsp", words = { "lspconfig%.settings%." } },
		},
	},
}
