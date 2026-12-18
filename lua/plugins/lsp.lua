-- lua/plugins/coding.lua
return {
	{
		"nvim-treesitter/nvim-treesitter",
		branch = "master",
		lazy = false,
		build = ":TSUpdate",
		config = function()
			require("nvim-treesitter.configs").setup({
				ensure_installed = {
					"markdown",
					"markdown_inline",
					"latex",
					"javascript",
					"typescript",
					"html",
					"css",
					"json",
					"yaml",
					"lua",
					"bash",
					"vim",
					"vimdoc",
				},
				highlight = { enable = true },
			})
		end,
	},
}
