-- lua/plugins/floaterm.lua
return {
  "nvzone/floaterm",
  dependencies = "nvzone/volt",
  cmd = "FloatermToggle",
  keys = {
    {
      "<C-Space>",
      "<cmd>FloatermToggle<cr>",
      mode = { "n", "t" },        -- works from the terminal too, so the same key hides it
      desc = "Toggle floating terminal",
    },
  },
  opts = {
    border = false,
    size = { h = 60, w = 70 },
    terminals = {
      { name = "Terminal" },
    },
  },
}
