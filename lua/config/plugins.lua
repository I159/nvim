require("lazy").setup({
  { "jiangmiao/auto-pairs" },
  { "preservim/nerdcommenter" },
  { "tomtom/tlib_vim" },
  { "vim-airline/vim-airline" },
  { "jeetsukumaran/vim-buffergator" },
  { 
    "garbas/vim-snipmate",
    dependencies = {
      "MarcWeber/vim-addon-mw-utils",
      "tomtom/tlib_vim",
      "honza/vim-snippets"
    },
    config = function()
      vim.g.snipMate = { snippet_version = 1 }
      vim.keymap.set('i', '<Tab>', '<Plug>snipMateNextOrTrigger', { silent = true })
      vim.keymap.set('s', '<Tab>', '<Plug>snipMateNextOrTrigger', { silent = true })
    end
  },
  { "honza/vim-snippets" },
  { "michalbachowski/vim-wombat256mod" },
  { "MarcWeber/vim-addon-mw-utils" },
  { "tpope/vim-surround" },
  { "tpope/vim-eunuch" },
  { 
    "preservim/nerdtree",
    config = function()
      vim.g.NERDTreeShowHidden = 1
      vim.g.NERDTreeIgnore = {'\\.pyc$', '\\.egg-info', '__pycache__', 'dist', 'vendor', '\\.zip$'}
    end
  },
  { "elzr/vim-json" },
  { "tarekbecker/vim-yaml-formatter",
    config = function()
      vim.g.yaml_formatter_indent_collection = 1
    end
  },
  { "mileszs/ack.vim" },
  { "mgedmin/coverage-highlight.vim" },
  { "majutsushi/tagbar" },
  { "hashivim/vim-terraform" },
  { "martinda/Jenkinsfile-vim-syntax" },
  { "vim-scripts/groovy.vim" },
  { "chiedo/vim-case-convert" },
  { "EvanDotPro/nerdtree-chmod" },
  { "davidhalter/jedi-vim" },
  { "rking/ag.vim" },
  { "tpope/vim-fugitive" },
  { "vim-test/vim-test" },
  { "airblade/vim-gitgutter" },
  
  { "jeetsukumaran/vim-indentwise" },
  { "dense-analysis/ale" },
  { "sheerun/vim-polyglot" },
  
  { "fatih/vim-go" },
  
  { "pangloss/vim-javascript" },
  { "ternjs/tern_for_vim", build = "npm install" },
  { "prettier/vim-prettier", build = "npm install" },
})
