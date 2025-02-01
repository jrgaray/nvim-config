local cmd = vim.cmd -- to execute Vim commands e.g. cmd('pwd')
local fn = vim.fn -- to call Vim functions e.g. fn.bufnr()
local g = vim.g -- a table to access global variables
local opt = vim.opt -- to set options

local function map(mode, lhs, rhs, opts)
	local options = { noremap = true }
	if opts then
		options = vim.tbl_extend("force", options, opts)
	end
	vim.api.nvim_set_keymap(mode, lhs, rhs, options)
end

local function ripgrep()
	require("fzf-lua").grep_visual()
end

local function files()
	require("fzf-lua").files()
end
local function cd()
	require("oil.actions").cd.callback()
end

opt.termguicolors = true
opt.relativenumber = true
opt.tabstop = 2
opt.shiftwidth = 2
opt.expandtab = true
opt.foldmethod = "expr"
opt.exrc = true
opt.foldexpr = "nvim_treesitter#foldexpr()"
opt.completeopt = "menu,menuone,noselect"
opt.updatetime = 100
g.loaded_netrw = 1
g.loaded_netrwPlugin = 1

cmd("set nofoldenable")
cmd("set clipboard+=unnamedplus")
cmd("set number")
cmd([[ set grepprg=rg\ --vimgrep ]])
cmd("colorscheme tokyonight-night")
cmd("set noswapfile")

g["rainbow_active"] = 1
g["prettier#autoformat"] = 1
g["prettier#autoformat_require_pragma"] = 0
g["dirvish_git_show_ignored"] = 1

local function oilCallback()
	require("oil").open()
end

-- Ripgrep to search files
-- cmd 'autocmd BufEnter * silent! lcd %:p:h'
-- map('n', '<C-f>', ':lcd %:p:h :Rg<Enter>')
map("n", "<space>fr", "", { noremap = true, callback = ripgrep })
map("n", "<space>ff", "", { noremap = true, callback = files })
map("n", "<space>cd", "", { noremap = true, callback = cd })
map("n", "j", "gj")
map("n", "k", "gk")
map("n", "<Leader>ca", ":w <bar> %bd <bar> e# <CR>")
map("n", "-", "", { desc = "Open parent directory", callback = oilCallback })
