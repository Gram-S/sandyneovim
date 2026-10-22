return {
	"folke/noice.nvim",
	event = "VeryLazy",
	dependencies = {
		"MunifTanjim/nui.nvim",
		"rcarriga/nvim-notify", -- Optional, for pretty notifications
	},
	config = function()
		require("noice").setup({
			cmdline = {
				view = "cmdline_popup", -- Throws cmdline into a beautiful pop-up
			},
			presets = {
				command_palette = true, -- Positions it top-center like a launcher
			},
		})
	end,
}
