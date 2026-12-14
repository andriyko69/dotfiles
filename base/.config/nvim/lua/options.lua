local o = vim.opt

o.number = true
o.relativenumber = true
o.signcolumn = "yes"
o.cursorline = true
o.termguicolors = true
o.winborder = "single" -- sharp corners for all native Neovim floats

o.expandtab = true
o.shiftwidth = 4
o.tabstop = 4
o.smartindent = true
o.wrap = false

o.ignorecase = true
o.smartcase = true
o.incsearch = true
o.hlsearch = true

o.splitright = true
o.splitbelow = true
o.scrolloff = 8
o.updatetime = 250
o.undofile = true
o.swapfile = false
o.clipboard = "unnamedplus" -- uses wl-clipboard on Wayland
