return {
	"hrsh7th/nvim-cmp",
	dependencies = {
		"hrsh7th/cmp-nvim-lsp",
		"hrsh7th/cmp-buffer",
		"hrsh7th/cmp-path",
		"hrsh7th/cmp-cmdline",
		"onsails/lspkind.nvim",
		"hrsh7th/cmp-nvim-lsp-signature-help",
	},
	config = function()
		local cmp = require("cmp")
		local lspkind = require("lspkind")

		cmp.setup({
			mapping = cmp.mapping.preset.insert({
				["<C-f>"] = cmp.mapping.scroll_docs(3),
				["<C-b>"] = cmp.mapping.scroll_docs(-3),
			}),

			sources = cmp.config.sources({
				{ name = "lazydev" },
			}, {
				{ name = "nvim_lsp" },
				{ name = "nvim_lsp_signature_help" },
				{ name = "path" },
				{ name = "buffer", keyword_length = 5 },
			}),

			snippet = {
				expand = function(args)
					vim.snippet.expand(args.body)
				end,
			},

			-- I like "native" so far but let's give this a try...
			view = {
				entries = { name = "custom", selection_order = "near_cursor" },
			},

			formatting = {
				format = lspkind.cmp_format({
					mode = "symbol_text",
					menu = {
						nvim_lsp = "[LSP]",
						nvim_lsp_signature_help = "[LSPsg]",
						lazydev = "[LazyDev]",
						path = "[Path]",
						buffer = "[Buffer]",
						cmdline = "[Cmd]",
					},
				}),
			},
		})

		cmp.setup.cmdline({ "/", "?" }, {
			mapping = cmp.mapping.preset.cmdline(),
			sources = { { name = "buffer" } },
		})

		cmp.setup.cmdline(":", {
			mapping = cmp.mapping.preset.cmdline(),
			sources = { { name = "cmdline" } },
		})
	end,
}
