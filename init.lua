require("config.lazy")

local modes = { 'n', 'x', 'o' }

vim.opt.clipboard = "unnamedplus" -- Use the global clipboard for all methods  
vim.api.nvim_set_keymap('n', ';', ':', { noremap = true }) -- Use ; to open command


-- Shift+Down / Shift+Up: move 10 lines in all modes
vim.keymap.set(modes, '<S-Down>', '10j', { desc = 'Down 10 lines' })
vim.keymap.set(modes, '<S-Up>',   '10k', { desc = 'Up 10 lines' })

vim.keymap.set('i', '<S-Down>', '<C-o>10j', { desc = 'Down 10 lines' })
vim.keymap.set('i', '<S-Up>',   '<C-o>10k', { desc = 'Up 10 lines' })

-- vim.keymap.set('n', '<Space>', 'viw', { desc = 'Visual select back to word start' })
-- vim.keymap.set('x', '<Space>', 'V', { desc = 'Switch to visual line' })

vim.opt.number = true -- Show line number
vim.opt.cursorline = true -- Show cursor line
vim.opt.linebreak = true
vim.opt.spell = true

vim.opt.tabstop = 4 -- Tab is 4 spaces
vim.opt.shiftwidth = 4 -- Indentition size
vim.opt.softtabstop = 4 -- idk what this does
vim.opt.laststatus = 0 -- Turn off the status bar
vim.opt.ruler = false -- Get rid of column numbers 

-- Disable autocommand
vim.api.nvim_create_autocmd('FileType', {
  desc = 'Disable automatic comment continuation',
  callback = function()
    vim.opt_local.formatoptions:remove({ 'r', 'o' })
  end,
})

vim.opt.showtabline = 2
vim.opt.tabline = "%#TabLineButtonEdge#\u{e0b6}%#TabLineButton# %f %m %#TabLineButtonEdge#\u{e0b4}%#TabLineFill#"
