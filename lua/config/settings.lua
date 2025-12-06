vim.opt.compatible = false
vim.opt.number = true
vim.opt.confirm = true
vim.opt.wrap = false
vim.opt.spell = true
vim.cmd('hi clear SpellBad')
vim.cmd('hi SpellBad cterm=underline')

vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.list = true
vim.opt.listchars = { trail = '.', tab = '>-' }

vim.opt.backup = true
vim.opt.swapfile = true
vim.opt.dir = '/tmp'
vim.opt.backupdir = '/tmp'
vim.opt.directory = '/tmp'

vim.opt.foldmethod = 'manual'
vim.opt.foldlevel = 10
vim.opt.scrolloff = 50

vim.opt.synmaxcol = 128
vim.cmd('syntax sync minlines=256')
vim.opt.lazyredraw = true

vim.g.pymode_rope = 0
vim.g.mapleader = ','
vim.g.AutoPairsShortcutToggle = '<leader>pp'

vim.filetype.plugin = 'on'
vim.filetype.indent = 'on'
vim.cmd('syntax on')

local ok, _ = pcall(vim.cmd, 'colorscheme wombat256mod')
if not ok then
  vim.cmd('colorscheme default')
end

vim.api.nvim_create_autocmd("BufReadPost", {
  pattern = "*",
  callback = function()
    local line = vim.fn.line
    if line("'\"") > 1 and line("'\"") <= line("$") then
      vim.cmd('normal! g`"')
    end
  end,
})

vim.api.nvim_create_autocmd("BufEnter", {
  pattern = "*",
  callback = function()
    if vim.fn.winnr("$") == 1 and vim.bo.filetype == "nerdtree" then
      vim.cmd("q")
    end
  end,
})
