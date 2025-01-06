local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
	vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"https://github.com/folke/lazy.nvim.git",
		"--branch=stable", -- latest stable release
		lazypath,
	})
end
vim.opt.rtp:prepend(lazypath)

local plugins = {
	{ "folke/neoconf.nvim", config = true },
	"mhartington/formatter.nvim",
	"tamago324/nlsp-settings.nvim",
	"famiu/bufdelete.nvim",
	"hiphish/rainbow-delimiters.nvim",
	"norcalli/nvim-colorizer.lua",
	{
		"folke/lazydev.nvim",
		ft = "lua", -- only load on lua files
		opts = {
			library = {
				-- See the configuration section for more details
				-- Load luvit types when the `vim.uv` word is found
				{ path = "luvit-meta/library", words = { "vim%.uv" } },
			},
		},
	},
	{ "Bilal2453/luvit-meta", lazy = true }, -- optional `vim.uv` typings
	{
		"folke/tokyonight.nvim",
		lazy = false,
		priority = 1000,
		opts = {},
	},
	{
		"barrett-ruth/import-cost.nvim",
		build = "sh install.sh pnpm",
		config = true,
	},
	{
		"theHamsta/nvim_rocks",
		event = "VeryLazy",
		build = "pip3 install --user hererocks && python3 -mhererocks . -j2.1.0-beta3 -r3.0.0 && cp nvim_rocks.lua lua",
	},
	"williamboman/mason.nvim",
	"williamboman/mason-lspconfig.nvim",
	"neovim/nvim-lspconfig",
	"tpope/vim-commentary",
	"nvim-lualine/lualine.nvim",
	"akinsho/toggleterm.nvim",
	{ "junegunn/fzf", build = "./install --bin" },
	{
		"ibhagwan/fzf-lua",
		-- optional for icon support
		dependencies = { "nvim-tree/nvim-web-devicons" },
		config = function()
			-- calling `setup` is optional for customization
			require("fzf-lua").setup({
				fzf_opts = {
					["--layout"] = "reverse",
				},
			})
		end,
	},
	{

		"nvim-treesitter/nvim-treesitter",
		cmd = "TSUpdate",
	},
	-- Git stuff
	"tpope/vim-fugitive",
	"airblade/vim-gitgutter",
	-- Autocomplete TSX tags
	"windwp/nvim-ts-autotag",
	-- Autocomplete brackets
	"windwp/nvim-autopairs",
	-- Completion Plugins
	"hrsh7th/cmp-nvim-lsp",
	"hrsh7th/cmp-buffer",
	"hrsh7th/cmp-path",
	"hrsh7th/cmp-cmdline",
	{
		"hrsh7th/nvim-cmp",
		-- dependencies = { "roginfarrer/cmp-css-variables" },
	},
	"hrsh7th/cmp-nvim-lsp", -- LSP source for nvim-cmp
	"saadparwaiz1/cmp_luasnip", -- Snippets source for nvim-cmp
	"L3MON4D3/LuaSnip", -- Snippets plugin
	-- File Explorer Stuffs
	"stevearc/oil.nvim",
	"nvim-lua/plenary.nvim",
	"kyazdani42/nvim-web-devicons",
	"pmizio/typescript-tools.nvim",
	"zbirenbaum/copilot.lua",
	{
		"zbirenbaum/copilot.lua",
		cmd = "Copilot",
		event = "InsertEnter",
		config = function()
			require("copilot").setup({
				suggestion = { enabled = false },
				panel = { enabled = false },
			})
		end,
	},
	{
		"zbirenbaum/copilot-cmp",
		config = function()
			require("copilot_cmp").setup()
		end,
	},
	{
		"CopilotC-Nvim/CopilotChat.nvim",
		branch = "main",
		dependencies = {
			{ "zbirenbaum/copilot.lua" }, -- or github/copilot.vim
			{ "nvim-lua/plenary.nvim" }, -- for curl, log wrapper
		},
		-- keys = {
		-- 	{ "<space>cc", "<Cmd>CopilotChat<CR>", mode = "v", desc = "Copilot Chat" },
		-- },
		opts = {
			debug = true, -- Enable debugging
			-- See Configuration section for rest
			--
		},
		-- See Commands section for default commands if you want to lazy load on them
	},
	{
		"ThePrimeagen/harpoon",
		branch = "harpoon2",
		dependencies = { "nvim-lua/plenary.nvim" },
	},
	-- {
	-- 	"jedrzejboczar/exrc.nvim",
	-- 	dependencies = { "neovim/nvim-lspconfig" }, -- (optional)
	-- 	config = true,
	-- },
}

require("lazy").setup(plugins)
