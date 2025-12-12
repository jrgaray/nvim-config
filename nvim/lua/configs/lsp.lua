local vim_d = vim.diagnostic
local capabilities = require("cmp_nvim_lsp").default_capabilities()

require("neoconf").setup()

local lsps = {
	"graphql",
	"ts_ls",
	"cssls",
	"cssmodules_ls",
	"css_variables",
	"ltex",
	"pyright",
	"clangd",
	"lua_ls",
	"gopls",
	"svelte",
}

vim.lsp.enable(lsps)

local opts = { noremap = true, silent = true }
vim.keymap.set("n", "<space>e", vim_d.open_float, opts)
vim.keymap.set("n", "[d", vim_d.goto_prev, opts)
vim.keymap.set("n", "]d", vim_d.goto_next, opts)
vim.keymap.set("n", "<space>q", vim_d.setloclist, opts)

local on_attach = function(client, bufnr)
	if client.name == "svelte" then
		vim.api.nvim_create_autocmd("BufWritePost", {
			pattern = { "*.js", "*.ts" },
			group = vim.api.nvim_create_augroup("svelte_ondidchangetsorjsfile", { clear = true }),
			callback = function(ctx)
				-- Here use ctx.match instead of ctx.file
				client.notify("$/onDidChangeTsOrJsFile", { uri = ctx.match })
			end,
		})
	end
	-- Mappings.
	-- See `:help vim.lsp.*` for documentation on any of the below functions
	local bufopts = { noremap = true, silent = true, buffer = bufnr }
	vim.keymap.set("n", "gD", vim.lsp.buf.declaration, bufopts)
	vim.keymap.set("n", "gd", vim.lsp.buf.definition, bufopts)
	vim.keymap.set("n", "K", vim.lsp.buf.hover, bufopts)
	vim.keymap.set("n", "gi", vim.lsp.buf.implementation, bufopts)
	vim.keymap.set("n", "<C-k>", vim.lsp.buf.signature_help, bufopts)
	vim.keymap.set("n", "<space>wa", vim.lsp.buf.add_workspace_folder, bufopts)
	vim.keymap.set("n", "<space>wr", vim.lsp.buf.remove_workspace_folder, bufopts)
	vim.keymap.set("n", "<space>D", vim.lsp.buf.type_definition, bufopts)
	vim.keymap.set("n", "<space>rn", vim.lsp.buf.rename, bufopts)
	vim.keymap.set("n", "<space>ca", vim.lsp.buf.code_action, bufopts)
	vim.keymap.set("n", "gr", vim.lsp.buf.references, bufopts)
	vim.keymap.set("n", "<space>f", function()
		vim.lsp.buf.format({ async = true })
	end, bufopts)
end

for _, lsp in ipairs(lsps) do
	if lsp == "lua_ls" then
		vim.lsp.config(lsp, {
			settings = {
				Lua = {
					diagnostics = {
						globals = { "vim" },
					},
					completion = {
						callSnippet = "Replace",
					},
				},
			},
			on_attach = on_attach,
			capabilities = capabilities,
		})
	else
		vim.lsp.config(lsp, {
			on_attach = on_attach,
			capabilities = capabilities,
		})
	end
end
