-- lua/plugins/toggleterm.lua
return {
  "akinsho/toggleterm.nvim",
  version = "*",
  keys = {
    { "<C-Space>", desc = "Toggle terminal" },
    { "<leader>1", "<cmd>1ToggleTerm<cr>", desc = "Terminal 1" },
    { "<leader>2", "<cmd>2ToggleTerm<cr>", desc = "Terminal 2" },
    { "<leader>3", "<cmd>3ToggleTerm<cr>", desc = "Terminal 3" },
    { "<leader>ts", "<cmd>TermSelect<cr>", desc = "Select terminal" },
  },
  opts = {
    direction = "float",
    open_mapping = [[<C-Space>]],
    float_opts = { border = "curved" },
  },
}
