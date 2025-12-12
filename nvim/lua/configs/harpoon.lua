local harpoon = require("harpoon")
local extensions = require("harpoon.extensions")

-- REQUIRED
harpoon:setup({})

local isOpen = false
local currentDir = nil

local dir = "/Users/jose.morris-garay/Developer/glassdoor/profiles-next"

harpoon:extend(extensions.builtins.command_on_nav(':lua require("oil.actions").cd.callback()'))

vim.keymap.set("n", "<space>ha", function()
	harpoon:list():add()
end)
vim.keymap.set("n", "<space>hh", function()
	if not isOpen then
		currentDir = vim.loop.cwd()
		vim.cmd({ cmd = "cd", args = { dir } })
	elseif isOpen and currentDir ~= nil then
		vim.cmd({ cmd = "cd", args = { currentDir } })
	end

	harpoon.ui:toggle_quick_menu(harpoon:list())
end)

-- Toggle previous & next buffers stored within Harpoon list
vim.keymap.set("n", "<space>hp", function()
	harpoon:list():prev()
end)
vim.keymap.set("n", "<space>hn", function()
	harpoon:list():next()
end)
