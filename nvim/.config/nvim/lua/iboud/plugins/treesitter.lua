return {
	"nvim-treesitter/nvim-treesitter",
	lazy = false,
	build = ":TSUpdate",
	config = function()
		local ts = require("nvim-treesitter")
		local parsers = {
			"bash",
			"json",
			"lua",
			"markdown",
			"markdown_inline",
			"python",
			"regex",
			"vim",
			"vimdoc",
			"yaml",
			"go",
			"javascript",
			"typescript",
			"xml",
			"rust",
			"cpp",
			"c",
			"cmake",
			"make",
			"doxygen",
		}

		for _, parser in ipairs(parsers) do
			ts.install(parser)
		end

		local filetypes = {}
		for _, parser in ipairs(parsers) do
			local parser_filetypes = vim.treesitter.language.get_filetypes(parser)
			for _, parser_filetype in pairs(parser_filetypes) do
				table.insert(filetypes, parser_filetype)
			end
		end

		vim.api.nvim_create_autocmd("FileType", {
			pattern = filetypes,
			callback = function()
				vim.treesitter.start()
			end,
		})
	end,
}
