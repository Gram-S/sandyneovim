-- lua/plugins/bufferline.lua
return {
  "akinsho/bufferline.nvim",
  version = "*",
  dependencies = "nvim-tree/nvim-web-devicons",
  event = "VeryLazy",
  keys = {
    { "<Tab>",   "<cmd>BufferLineCycleNext<cr>", desc = "Next buffer" },
    { "<S-Tab>", "<cmd>BufferLineCyclePrev<cr>", desc = "Prev buffer" },
    { "<leader>x", "<cmd>bdelete<cr>",           desc = "Close buffer" },
  },
  opts = {
    options = {
      mode = "buffers",
      offsets = {
        { filetype = "NvimTree", text = "File Explorer", highlight = "Directory", separator = true },
      },
    },
  },
}
