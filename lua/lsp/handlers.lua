-- LSP server configurations
local M = {}
local create_autocmd = vim.api.nvim_create_autocmd

M.setup = function(lspconfig, on_attach, capabilities)
	local ensure_installed_servers = {
		"cssls",
		"pyright",
		"emmet_ls",
		"sqlls",
		"intelephense",
		"gopls",
		"vtsls",
		"jdtls",
		"dartls",
	}

	for _, server_name in ipairs(ensure_installed_servers) do
		lspconfig[server_name].setup({
			on_attach = on_attach,
			capabilities = capabilities,
		})
	end

	-- Biome
	require("lspconfig").biome.setup({
		root_dir = function(fname)
			local root =
				require("lspconfig.util").root_pattern("biome.json", ".biomerc.json", "biome.jsonc", ".git")(fname)
			return root or vim.fn.getcwd()
		end,
	})

	create_autocmd("LspAttach", {
		callback = function(args)
			local client = vim.lsp.get_client_by_id(args.data.client_id)
			local bufnr = args.buf

			if client and client.name == "biome" then
				vim.api.nvim_create_autocmd("BufWritePre", {
					buffer = bufnr,
					callback = function()
						local params = {
							textDocument = vim.lsp.util.make_text_document_params(),
							range = {
								start = { line = 0, character = 0 },
								["end"] = { line = vim.api.nvim_buf_line_count(bufnr) - 1, character = 0 },
							},
							context = { only = { "source.organizeImports" }, diagnostics = {} },
						}

						vim.lsp.buf_request(bufnr, "textDocument/codeAction", params, function(err, actions)
							if err then
								print("LSP error:", err)
								return
							end
							if not actions or vim.tbl_isempty(actions) then
								print("No organizeImports action")
								return
							end

							local action = actions[1]
							if action.edit then
								vim.lsp.util.apply_workspace_edit(action.edit, "utf-16")
							end
							if action.command then
								vim.lsp.buf.execute_command(action.command)
							end

							-- No manual write here! Save continues after BufWritePre finishes
						end)
					end,
				})
			end
		end,
	})

	-- Java LSP
	create_autocmd("FileType", {
		pattern = "*.java",
		callback = function()
			local jdtls = require("jdtls")
			local home = os.getenv("HOME")

			local jdtls_path = home .. "/.local/share/nvim/mason/packages/jdtls"
			local config_path = jdtls_path .. "/config_mac_arm"

			local root_dir = require("jdtls.setup").find_root({ ".git", "pom.xml", "build.gradle" })
			if not root_dir then
				return
			end

			local workspace_folder = home .. "/.local/share/eclipse/" .. vim.fn.fnamemodify(root_dir, ":p:h:t")

			local config = {
				cmd = {
					"java",
					"-Declipse.application=org.eclipse.jdt.ls.core.id1",
					"-Dosgi.bundles.defaultStartLevel=4",
					"-Declipse.product=org.eclipse.jdt.ls.core.product",
					"-Dlog.protocol=true",
					"-Dlog.level=ALL",
					"-Xms1g",
					"--add-modules=ALL-SYSTEM",
					"--add-opens",
					"java.base/java.util=ALL-UNNAMED",
					"--add-opens",
					"java.base/java.lang=ALL-UNNAMED",
					"-jar",
					vim.fn.glob(jdtls_path .. "/plugins/org.eclipse.equinox.launcher_*.jar"),
					"-configuration",
					config_path,
					"-data",
					workspace_folder,
				},
				root_dir = root_dir,
				on_attach = on_attach,
				capabilities = capabilities,
			}

			jdtls.start_or_attach(config)
		end,
	})

	-- CSSLS
	lspconfig.cssls.setup({
		on_attach = on_attach,
		capabilities = capabilities,
		settings = {
			css = {
				lint = {
					unknownAtRules = "ignore",
				},
			},
			scss = {
				lint = {
					unknownAtRules = "ignore",
				},
			},
		},
	})

	-- Pyright
	local pyright_opts = {
		on_attach = on_attach,
		capabilities = capabilities,
		single_file_support = true,
		settings = {
			pyright = {
				disableLanguageServices = false,
				disableOrganizeImports = false,
				reportIncompatibleVariableOverride = false,
			},
			python = {
				analysis = {
					autoImportCompletions = true,
					autoSearchPaths = true,
					diagnosticMode = "workspace", -- openFilesOnly, workspace
					typeCheckingMode = "basic", -- off, basic, strict
					useLibraryCodeForTypes = true,
				},
			},
		},
	}
	lspconfig.pyright.setup(pyright_opts)

	local util = require("lspconfig.util")

	-- Dart LSP
	lspconfig.dartls.setup({
		on_attach = on_attach,
		capabilities = capabilities,
		cmd = { "dart", "language-server", "--protocol=lsp" },
		filetypes = { "dart" },
		root_dir = util.root_pattern("pubspec.yaml"),
		init_options = {
			onlyAnalyzeProjectsWithOpenFiles = true,
			suggestFromUnimportedLibraries = true,
			closingLabels = true,
			outline = true,
			flutterOutline = true,
		},
		settings = {
			dart = {
				completeFunctionCalls = true,
				showTodos = true,
			},
		},
	})

	-- Emmet LSP
	lspconfig.emmet_ls.setup({
		on_attach = on_attach,
		capabilities = capabilities,
		filetypes = {
			"css",
			"eruby",
			"html",
			"javascript",
			"javascriptreact",
			"sass",
			"scss",
			"svelte",
			"blade",
			"pug",
			"typescriptreact",
			"vue",
			"php",
			"htmldjango",
		},
		init_options = {
			html = {
				options = {
					["bem.enabled"] = true,
					["jsx.enabled"] = true,
					["output.selfClosingStyle"] = "xml",
				},
			},
		},
	})

	-- SQL LSP
	lspconfig.sqlls.setup({
		on_attach = on_attach,
		capabilities = capabilities,
		cmd = { "sql-language-server", "up", "--method", "stdio" },
		filetypes = { "sql", "mysql" },
		root_dir = util.root_pattern(".sqllsrc.json"),
		settings = {},
	})

	-- PHP Intelephense LSP
	local intelephense_bin_name = "intelephense"
	lspconfig.intelephense.setup({
		on_attach = on_attach,
		capabilities = capabilities,
		cmd = { intelephense_bin_name, "--stdio" },
		filetypes = { "php" },
		root_dir = function(pattern)
			local cwd = vim.loop.cwd()
			local root = util.root_pattern("composer.json", ".git")(pattern)

			-- prefer cwd if root is a descendant
			return util.path.is_descendant(cwd, root) and cwd or root
		end,
		settings = {
			intelephense = {
				files = {
					maxSize = 1000000,
				},
			},
		},
	})

	-- Go LSP (gopls) - common for Go development
	lspconfig.gopls.setup({
		on_attach = on_attach,
		capabilities = capabilities,
		cmd = { "gopls" },
		filetypes = { "go", "gomod", "work", "gotmpl" },
		root_dir = util.root_pattern("go.work", "go.mod", ".git"),
		settings = {
			gopls = {
				completeUnimported = true,
				usePlaceholders = true,
				analyses = {
					unusedparams = true,
				},
				staticcheck = true,
			},
		},
	})

	-- Vue LSP
	local vue_language_server_path = os.getenv("MASON")
		.. "/packages/vue-language-server/node_modules/@vue/language-server"

	local vue_plugin = {
		name = "@vue/typescript-plugin",
		location = vue_language_server_path,
		languages = { "vue" },
		configNamespace = "typescript",
	}
	local vtsls_config = {
		settings = {
			vtsls = {
				tsserver = {
					globalPlugins = {
						vue_plugin,
					},
				},
			},
		},
		filetypes = { "typescript", "javascript", "javascriptreact", "typescriptreact", "vue" },
	}

	local vue_ls_config = {}

	vim.lsp.config("vtsls", vtsls_config)
	vim.lsp.config("vue_ls", vue_ls_config)
	vim.lsp.enable({ "vtsls", "vue_ls" })
end

return M
