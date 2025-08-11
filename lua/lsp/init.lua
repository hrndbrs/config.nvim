-- LSP setup entry point
local lspconfig = require("lspconfig")
local handlers = require("lsp.handlers")
local capabilities = require("cmp_nvim_lsp").default_capabilities()

local function on_attach(client, bufnr)
	print("Attached to", client.name)
	client._registered_capabilities = client._registered_capabilities or {}

	-- Enable completion triggered by <C-x><C-o>
	vim.bo[bufnr].omnifunc = "v:lua.vim.lsp.omnifunc"

	-- Mappings.
	local opts = { noremap = true, silent = true, buffer = bufnr }

	-- Basic LSP keymaps
	vim.keymap.set("n", "gd", vim.lsp.buf.definition, { desc = "Go to Definition" })
	vim.keymap.set("n", "gD", vim.lsp.buf.declaration, { desc = "Go to Declaration" })
	vim.keymap.set("n", "gr", vim.lsp.buf.references, { desc = "Go to References" })
	vim.keymap.set("n", "gi", vim.lsp.buf.implementation, { desc = "Go to Implementation" })
	vim.keymap.set("n", "K", vim.lsp.buf.hover, { desc = "Hover Documentation" })
	vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, { desc = "Rename" })
	vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { desc = "Code Action" })
	vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, { desc = "Previous Diagnostic" })
	vim.keymap.set("n", "]d", vim.diagnostic.goto_next, { desc = "Next Diagnostic" })
	vim.keymap.set("n", "<leader>ld", vim.diagnostic.open_float, { desc = "Open Diagnostic Float" })
end

handlers.setup(lspconfig, on_attach, capabilities)

-- LSP general settings
vim.diagnostic.config({
	virtual_text = true,
	signs = true,
	update_in_insert = false,
	float = {
		focusable = false,
		style = "minimal",
		border = "single",
		source = "always",
		header = "",
		prefix = "",
	},
})
