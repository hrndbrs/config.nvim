local null_ls = require("null-ls")
local b = null_ls.builtins

null_ls.setup({
	sources = {
		-- Formatters
		b.formatting.prettier.with({
			filetypes = {
				"typescript",
				"typescriptreact",
				"css",
				"cssls",
				"vue",
				"html",
				"htmldjango",
				"javascript",
				"javascriptreact",
			},
		}),
		b.formatting.gofumpt,
		b.formatting.golines,
		b.formatting.goimports_reviser,
		b.formatting.black.with({
			filetypes = { "python" },
		}),
		b.formatting.stylua.with({
			filetypes = { "lua" },
		}),
		b.formatting.sqlfluff.with({
			filetypes = { "sql" },
		}),
	},
})
