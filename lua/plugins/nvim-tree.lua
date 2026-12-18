-- lua/plugins/nvim-tree.lua
return {
  "nvim-tree/nvim-tree.lua",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  cmd = { "NvimTreeToggle", "NvimTreeFindFile" },
  keys = {
    { "<leader>e", "<cmd>NvimTreeToggle<cr>", desc = "Toggle file tree" },
  },
  opts = {
    tab = {
      sync = {
        open = true,   -- tree opens in new tabs if open in current one
        close = true,  -- closing it in one tab closes it everywhere
      },
    },
    update_focused_file = { enable = true },

  renderer = {
    icons = {
      glyphs = {
        git = {
          unstaged = "~",
          staged = "+",
          unmerged = "!",
          renamed = "»",
          untracked = "?",
          deleted = "-",
          ignored = "·",
        },
      },
    },
  },
  },


}
