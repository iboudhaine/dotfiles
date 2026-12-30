return {
	"stevearc/conform.nvim",
	-- Run :help conform-formatters to find official names of formatters in conform
	-- Run :set filetype? to know the exact filetype of an open file
	opts = {
		formatters_by_ft = {
			lua = { "stylua" },
			python = { "ruff_format" },
			sh = { "beautysh" },
			cpp = { "clang-format" },
			c = { "clang-format" },
		},
		format_on_save = {
			lsp_format = "fallback",
			timeout_ms = 500,
		},
	},
}
