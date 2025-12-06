local map = vim.keymap.set
local opts = { noremap = true, silent = true }

vim.opt.backspace = '2'

map('n', '<leader>w', ':w<CR>', opts)
map('n', '<leader>q', ':q<CR>', opts)
map('n', '<leader>x', ':wq<CR>', opts)
map('n', '<leader>n', ':NERDTreeToggle<CR>', opts)
map('n', '<leader>v', ':BuffergatorToggle<CR>', opts)
map('n', '<leader>lb', 'i<CR><Esc>', opts)
map('n', '<leader>dt', ':%s/\\s\\+$//e<CR>', opts)
map('n', '<F4>', ':set hlsearch! hlsearch?<CR>', opts)
map('n', '<leader>mp', ':map<CR>', opts)
map('n', '<leader>hi', ':help index<CR>', opts)
map('n', '<leader>bb', '%ma%x`ax', opts)
map('n', '<leader>pl', ':Lazy<CR>', opts)
map('n', '<leader>ed', ':edit<CR>', opts)
map('n', '<S-Right>', '<c-w>l', opts)
map('n', '<S-Left>', '<c-w>h', opts)
map('n', 'ˆ', '<c-w>k', opts)
map('n', '´', '<c-w>j', opts)
map('n', '<leader>ss', ':!mks .vimsessions.vim<CR>', opts)
map('n', '<leader>ls', ':source .vimsessions.vim<CR>', opts)
map('n', '<leader>ac', ':Ack!<Space>', { noremap = true })
map('n', '<leader>hc', ':HighlightCoverage<CR>', opts)
map('n', '<F8>', ':TagbarToggle<CR>', opts)

map('n', '<leader>jf', ":execute '%!python -m json.tool'<CR>", opts)
map('n', '<leader>yf', ':YAMLFormat<CR>', opts)

map('n', '<leader>t', ':TestNearest<CR>', opts)

map('n', 'µ', ':m .+1<CR>==', opts)
map('n', '∂', ':m .-2<CR>==', opts)
map('i', '√', '<c-r><c-o>+', opts)

map('i', '<leader>cts', ':CamelToSnakeSel', opts)
