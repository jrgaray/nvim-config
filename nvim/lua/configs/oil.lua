local oil = require("oil")
oil.setup({
	lsp_file_methods = {
		enabled = true,
		timeout_ms = 1000,
		autosave_changes = true,
	},
	keymaps = {
		["t"] = function()
			require("oil").select({ tab = true }, function()
				require("oil.actions").cd.callback()
			end)
		end,
		["<C-t>"] = '<Cmd>execute v:count . "ToggleTerm"<CR>',
		["<CR>"] = function()
			require("oil").select()
		end,
	},
	view_options = {
		show_hidden = true,
	},
})
