vim.opt_local.colorcolumn = "121"
vim.cmd('highlight ColorColumn ctermbg=233')
vim.cmd('highlight OverLength ctermfg=244')
vim.fn.matchadd('OverLength', '\\%121v.*')

vim.g.python_highlight_all = 1

vim.g.ale_fixers = { python = { 'isort', 'black', 'autoimport', 'pyflyby' } }
vim.g.ale_linters = { python = { 'pylint', 'prospector', 'mypy', 'bandit' } }
vim.g.ale_completion_enabled = 0
vim.g.ale_completion_delay = 1
vim.g.ale_set_highlights = 1
vim.g.ale_python_isort_options = '--settings-path .'
vim.g.ale_python_black_options = '--line-length=120'

vim.g.ale_python_pylsp_executable = 'pylsp'
vim.g.ale_disable_lsp = 0
vim.g.ale_python_pylsp_enabled = 1

vim.g['jedi#goto_definitions_command'] = '<leader>jd'
vim.g['jedi#documentation_command'] = '<leader>jD'
vim.g['jedi#usages_command'] = '<leader>ju'
vim.g['jedi#rename_command'] = '<leader>jr'

vim.opt_local.omnifunc = 'jedi#completions'

local map = vim.keymap.set
local opts = { noremap = true, buffer = true }

map('n', '<leader>fx', ':ALEFix<CR>', opts)
map('n', '<leader>aj', ':ALENext<CR>', opts)
