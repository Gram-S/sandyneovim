-- lua/plugins/themery.lua
return {
  { "projekt0n/github-nvim-theme", lazy = true },
  { "catppuccin/nvim", name = "catppuccin", lazy = true },
  { "folke/tokyonight.nvim", lazy = true },
  {
    "zenbones-theme/zenbones.nvim",
    dependencies = "rktjmp/lush.nvim",
    lazy = true,
  },

  {
    "zaldih/themery.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      require("themery").setup({
        themes = {
          -- Dark
          { name = "Catppuccin",          colorscheme = "catppuccin-frappe" },
          { name = "GitHub High Contrast",  colorscheme = "github_dark_high_contrast" },
          { name = "Tokyo Night",          colorscheme = "tokyonight-storm" },
          { name = "Zenbones",              colorscheme = "zenbones", before = [[vim.o.background = "dark"]] },

          -- Light
          { name = "(Light) Catppuccin",           colorscheme = "catppuccin-latte" },
          { name = "(Light) GitHub High Contrast", colorscheme = "github_light_high_contrast" },
          { name = "(Light) Tokyo Night",            colorscheme = "tokyonight-day" },
          { name = "(Light) Zenbones",             colorscheme = "zenbones", before = [[vim.o.background = "light"]] },
        },

        livePreview = true,

        globalAfter = [[
          vim.opt.guicursor = "n-v-c-sm:block-NormalCursor,i-ci-ve:ver25,r-cr:hor20,o:hor50"
          vim.cmd('highlight Visual guibg=#0065d2 guifg=#ffffff')
          vim.cmd('highlight MatchParen guibg=#6153CC guifg=#ffffff')
          vim.api.nvim_set_hl(0, "NormalCursor", { bg = "#6153CC" })

          local normal_bg = vim.api.nvim_get_hl(0, { name = "Normal" }).bg
          local button_bg = vim.api.nvim_get_hl(0, { name = "CursorLine" }).bg or 0x30363d
          vim.api.nvim_set_hl(0, "TabLineFill", { bg = normal_bg })
          vim.api.nvim_set_hl(0, "TabLineButton", { fg = "#8b949e", bg = button_bg })
          vim.api.nvim_set_hl(0, "TabLineButtonEdge", { fg = button_bg, bg = normal_bg })
        ]],
      })

      vim.keymap.set("n", "<leader>c", "<cmd>Themery<cr>", { desc = "Open Themery" })
    end,
  },
}
