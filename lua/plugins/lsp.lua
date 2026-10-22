-- lua/plugins/coding.lua
return {
	-- Syntax highlighting (this is what colors the js blocks in markdown)
	{
		"nvim-treesitter/nvim-treesitter",
		lazy = false,
		build = ":TSUpdate",
		config = function()
			require("nvim-treesitter").install({
				"markdown",
				"markdown_inline",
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
			})
			vim.api.nvim_create_autocmd("FileType", {
				pattern = {
					"markdown",
					"javascript",
					"typescript",
					"html",
					"css",
					"json",
					"yaml",
					"lua",
					"sh",
				},
				callback = function()
					vim.treesitter.start()
				end,
			})
		end,
	},

	-- Completion
	{
		"saghen/blink.cmp",
		version = "1.*",
		opts = {
			keymap = { preset = "enter" }, -- <CR> accepts; use "default" for <C-y>
			sources = { default = { "lsp", "path", "snippets", "buffer" } },
		},
	},

	-- Language servers
	{
		"neovim/nvim-lspconfig",
		dependencies = {
			"mason-org/mason.nvim",
			"mason-org/mason-lspconfig.nvim",
			"saghen/blink.cmp",
		},
		config = function()
			require("mason").setup()
			vim.lsp.config("*", {
				capabilities = require("blink.cmp").get_lsp_capabilities(),
			})
			require("mason-lspconfig").setup({
				ensure_installed = { "vtsls", "marksman", "jsonls", "html", "cssls", "lua_ls" },
			})
		end,
	},

	-- Formatters
	{
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		dependencies = { "mason-org/mason.nvim" },
		opts = { ensure_installed = { "prettier", "stylua" } },
	},
	{
		"stevearc/conform.nvim",
		event = "BufWritePre",
		opts = {
			formatters_by_ft = {
				javascript = { "prettier" },
				typescript = { "prettier" },
				json = { "prettier" },
				css = { "prettier" },
				html = { "prettier" },
				lua = { "stylua" },
			},
			format_on_save = { timeout_ms = 500, lsp_format = "fallback" },
		},
	},
}
