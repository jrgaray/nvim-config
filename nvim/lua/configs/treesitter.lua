require("nvim-treesitter.configs").setup({
	ensure_installed = { "tsx", "lua", "html", "json", "css", "go", "java", "vimdoc" },
	highlight = {
		enable = true,
		additional_vim_regex_highlighting = false,
	},
})
