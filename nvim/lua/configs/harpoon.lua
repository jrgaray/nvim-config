local harpoon = require("harpoon")
local extensions = require("harpoon.extensions")

-- REQUIRED
local cwd = vim.loop.cwd()
harpoon:setup({
	settings = {
		key = function()
			return cwd
		end,
	},
})

harpoon:extend(extensions.builtins.command_on_nav(':lua require("oil.actions").cd.callback()'))

vim.keymap.set("n", "<space>ha", function()
	harpoon:list():add()
end)
vim.keymap.set("n", "<space>hh", function()
	harpoon.ui:toggle_quick_menu(harpoon:list())
end)

-- Toggle previous & next buffers stored within Harpoon list
vim.keymap.set("n", "<space>hp", function()
	harpoon:list():prev()
end)
vim.keymap.set("n", "<space>hn", function()
	harpoon:list():next()
end)
