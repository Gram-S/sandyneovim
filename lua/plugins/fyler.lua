return {
  {
    "nvim-mini/mini.icons",
    opts = {},
  },
  {
    "FylerOrg/fyler.nvim",
    dependencies = { "nvim-mini/mini.icons" },
    lazy = false,
    opts = {
      kind = "split_left_most",
	  kind_presets = {
		split_left_most = { width = 30 },  -- 30 columns; or '15%' for a percentage
	  },
      integrations = { icon = "mini_icons" },
      win_opts = { spell = false },  -- no spellcheck in the tree

mappings = {
  n = {
    -- open in the editing window; the tree stays open on the left
    ["<CR>"] = { action = "select", args = { pick = false, close = false } },
  },
},
      ui = {
        hidden_items = {
          switches = {},
        },
      },
    },
    keys = {
      { "<leader>e", "<cmd>Fyler<cr>", desc = "Open file tree" },
    },
  },
}
