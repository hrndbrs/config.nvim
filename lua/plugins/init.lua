-- Core plugins

require("lazy").setup({
	{ "anaypurohit0907/Superfile.nvim" },
	{ "prisma/vim-prisma" },
	{
		"iamcco/markdown-preview.nvim",
		cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
		build = "cd app && npm install",
		init = function()
			vim.g.mkdp_filetypes = { "markdown" }
		end,
		ft = { "markdown" },
	},
	{
		"windwp/nvim-autopairs",
		event = "InsertEnter",
		config = function()
			require("nvim-autopairs").setup({})
		end,
	},
	{
		"kdheepak/lazygit.nvim",
		cmd = "LazyGit",
		dependencies = {
			"nvim-lua/plenary.nvim",
		},
	},
	{
		"nvim-tree/nvim-web-devicons",
		lazy = true,
	},
	{ "echasnovski/mini.nvim", version = "*" },
	{
		"akinsho/toggleterm.nvim",
		version = "*",
		config = true,
		opts = {
			size = 15,
			open_mapping = [[<c-\>]],
			hide_numbers = true,
			shade_terminals = true,
			shading_factor = 2,
			direction = "horizontal",
			start_in_insert = true,
			persist_size = true,
			close_on_exit = true,
			shell = vim.o.shell,
		},
	},
	{
		"nvim-tree/nvim-tree.lua",
		lazy = false, -- NvimTree is often loaded on startup
		cmd = { "NvimTreeToggle", "NvimTreeOpen", "NvimTreeClose" },
		opts = {
			filters = {
				custom = {},
			},
			view = {
				width = 30,
			},
			renderer = {
				group_empty = true,
			},
			diagnostics = {
				enable = true,
				icons = {
					hint = "",
					info = "",
					warning = "",
					error = "X",
				},
			},
			update_focused_file = {
				enable = true,
				update_root = true,
			},
			git = {
				enable = true,
				ignore = false,
			},
			actions = {
				open_file = {
					quit_on_open = true,
				},
			},
		},
	},
	{
		"nvim-lualine/lualine.nvim",
		lazy = false,
		opts = {
			options = {
				icons_enabled = true,
				theme = "auto",
				component_separators = { left = "", right = "" },
				section_separators = { left = "", right = "" },
				disabled_filetypes = {
					statusline = {},
					winbar = {},
				},
				ignore_focus = {},
				always_last_session = true,
				display_component_filenames = false,
			},
			sections = {
				lualine_a = { "mode" },
				lualine_b = { "branch", "diff", "diagnostics" },
				lualine_c = { "buffers" },
				lualine_x = { "diff", "encoding", "fileformat", "filetype" },
				lualine_y = { "progress" },
				lualine_z = { "location" },
			},
			inactive_sections = {
				lualine_a = {},
				lualine_b = {},
				lualine_c = { "filename" },
				lualine_x = { "location" },
				lualine_y = {},
				lualine_z = {},
			},
			tabline = {},
			extensions = {},
		},
	},
	{
		"akinsho/bufferline.nvim",
		lazy = false,
		enabled = false, -- Still assuming you want it disabled based on previous config snippet
		dependencies = "nvim-tree/nvim-web-devicons",
		opts = {
			options = {
				offsets = { { filetype = "NvimTree", text = "File Explorer", text_align = "left" } },
				indicator = {
					icon = "▎",
					style = "icon",
				},
				buffer_close_icon = "",
				modified_icon = "●",
				close_icon = "",
				left_trunc_marker = "",
				right_trunc_marker = "",
				themable = true,
				separator_style = "slant",
				always_visible = true,
				diagnostics = "nvim_lsp",
				diagnostics_indicator = function(count, level, diagnostics_dict, context)
					local icon = level:match("error") and " " or " "
					return " " .. icon .. count
				end,
				show_buffer_close_icons = true,
				show_close_icon = true,
				show_current_clonde_icon = true,
				show_tab_indicators = true,
				show_duplicate_last = true,
				enforce_regular_tabs = true,
				sort_by = "insert_after_current",
			},
		},
	},
	{
		"nvim-treesitter/nvim-treesitter",
		build = ":TSUpdate",
		lazy = false,
		opts = {
			ensure_installed = {
				"lua",
				"c",
				"cpp",
				"lua",
				"vim",
				"vimdoc",
				"query",
				"go",
				"gomod",
				"gosum",
				"python",
				"javascript",
				"typescript",
				"html",
				"css",
				"scss",
				"json",
				"yaml",
				"markdown",
				"rust",
				"dart",
				"php",
				"sql",
				"java",
				"ruby",
				"svelte",
				"vue",
			},
		},
		highlight = {
			enable = true,
			additional_vim_regex_highlighting = false,
		},
		config = function(_, opts)
			require("nvim-treesitter.configs").setup(opts)
		end,
		dependencies = {
			"nvim-treesitter/nvim-treesitter-textobjects",
			"p00f/nvim-ts-rainbow",
			"windwp/nvim-ts-autotag",
		},
	},
	{
		"nvim-treesitter/playground",
		cmd = "TSPlaygroundToggle",
	},

	{
		"rafamadriz/friendly-snippets",
		lazy = true, -- Can be lazy as LuaSnip will trigger its load
	},

	-- Snippet Engine (LuaSnip)
	{
		"L3MON4D3/LuaSnip",
		-- friendly-snippets is now a top-level plugin, so no need to list it here again
		dependencies = { "rafamadriz/friendly-snippets" }, -- Remove friendly-snippets from here if it was present
		config = function()
			-- This is crucial for LuaSnip to load snippets from installed snippet packs
			require("luasnip.loaders.from_vscode").lazy_load()
		end,
	},
	{
		"nvim-telescope/telescope.nvim",
		branch = "0.1.x",
		dependencies = {
			"nvim-lua/plenary.nvim",
			{
				"agoodshort/telescope-git-submodules.nvim",
				dependencies = "akinsho/toggleterm.nvim",
			},
		},
	},

	{
		"hrsh7th/nvim-cmp",
		event = "InsertEnter",
		dependencies = {
			"hrsh7th/cmp-nvim-lsp",
			"hrsh7th/cmp-buffer",
			"hrsh7th/cmp-path",
			"saadparwaiz1/cmp_luasnip",
			"L3MON4D3/LuaSnip",
			"rafamadriz/friendly-snippets",
			"tailwind-tools",
			"onsails/lspkind-nvim",
		},
		opts = function()
			return {
				-- ...
				formatting = {
					format = require("lspkind").cmp_format({
						before = require("tailwind-tools.cmp").lspkind_format,
					}),
				},
			}
		end,
		config = function()
			local cmp = require("cmp")
			local luasnip = require("luasnip")

			cmp.setup({
				snippet = {
					expand = function(args)
						luasnip.lsp_expand(args.body)
					end,
				},
				window = {
					completion = cmp.config.window.bordered(),
					documentation = cmp.config.window.bordered(),
				},
				mapping = cmp.mapping.preset.insert({
					["<C-b>"] = cmp.mapping.scroll_docs(-4),
					["<C-f>"] = cmp.mapping.scroll_docs(4),
					["<C-Space>"] = cmp.mapping.complete(),
					["<C-e>"] = cmp.mapping.abort(),
					["<CR>"] = cmp.mapping.confirm({ select = true }),
				}),
				sources = cmp.config.sources({
					{ name = "nvim_lsp" },
					{ name = "luasnip" },
					{ name = "buffer" },
					{ name = "path" },
				}),
			})
		end,
	},
	{
		"folke/which-key.nvim",
		event = "VeryLazy",
		config = function(_, opts)
			require("which-key").setup(opts)
		end,
	},
	{
		"akinsho/toggleterm.nvim",
		version = "*",
		cmd = "ToggleTerm",
		opts = {
			direction = "float",
			size = 20,
		},
	},
	{
		"folke/lazy.nvim",
		version = false,
	},
	{
		"folke/flash.nvim",
		event = "VeryLazy",
		opts = {},
    -- stylua: ignore
    keys = {
      { "s", mode = { "n", "x", "o" }, function() require("flash").jump() end, desc = "Flash" },
      { "S", mode = { "n", "x", "o" }, function() require("flash").treesitter() end, desc = "Flash Treesitter" },
      { "r", mode = "o", function() require("flash").remote() end, desc = "Remote Flash" },
      { "R", mode = "o", function() require("flash").treesitter_search() end, desc = "Remote Flash Treesitter" },
      { "<c-s>", mode = { "c" }, function() require("flash").toggle() end, desc = "Toggle Flash Search" },
    },
	},
	{
		"akinsho/flutter-tools.nvim",
		lazy = false,
		dependencies = {
			"nvim-lua/plenary.nvim",
			"stevearc/dressing.nvim",
		},
		config = true,
	},
	{
		"simrat39/rust-tools.nvim",
		dependencies = { "nvim-lspconfig" },
		config = function()
			require("rust-tools").setup({
				server = {
					on_attach = function(_, bufnr)
						local rt = require("rust-tools")
						vim.keymap.set("n", "<C-space>", rt.hover_actions.hover_actions, { buffer = bufnr })
						vim.keymap.set("n", "<Leader>a", rt.code_action_group.code_action_group, { buffer = bufnr })
					end,
				},
			})
		end,
	},
	{
		"folke/tokyonight.nvim",
		lazy = false,
		priority = 1000,
		opts = {},
	},
	{
		"MaximilianLloyd/ascii.nvim",
		dependencies = {
			"MunifTanjim/nui.nvim",
		},
		config = function()
			require("ascii").setup({})
		end,
	},
	{
		"craftzdog/solarized-osaka.nvim",
		lazy = false,
		priority = 1000,
		opts = {},
	},
	{
		"folke/trouble.nvim",
		cmd = { "TroubleToggle", "Trouble" },
		keys = {
			{ "<leader>x", "<CMD>TroubleToggle<CR>", desc = "Trouble" },
			{ "<leader>xX", "<CMD>Trouble diagnostics toggle filter.buf=0<CR>", desc = "Document diagnostics" },
			{ "<leader>xx", "<CMD>Trouble diagnostics toggle<CR>", desc = "Workspace diagnostics" },
			{ "<leader>xq", "<CMD>Trouble quickfix toggle<CR>", desc = "Quickfix list (Trouble)" },
		},
		opts = {
			use_diagnostic_signs = true,
			action_keys = {
				close = { "q", "<esc>" },
				cancel = "<C-e>",
			},
		},
	},
	{
		"Wansmer/treesj",
		keys = {
			{
				"<leader>m",
				"<CMD>TSJToggle<CR>",
				desc = "Toggle treesitter join",
			},
		},
		cmd = { "TSJToggle", "TSJSplit", "TSJJoin" },
		opts = { use_default_keymaps = false },
	},
	{
		"NvChad/nvim-colorizer.lua",
		event = "BufReadPre",
		config = function(_, opts)
			require("colorizer").setup(opts)
		end,
	},
	{ "marko-cerovac/material.nvim" },
	{
		"yuttie/comfortable-motion.vim",
	},

	{
		"folke/noice.nvim",
		event = "VeryLazy",
		opts = {

			background_colour = "Normal",
			lsp = {
				override = {
					["vim.lsp.util.convert_input_to_markdown_lines"] = true,
					["vim.lsp.util.stylize_markdown"] = true,
					["cmp.entry.get_documentation"] = true,
				},
			},
			presets = {
				command_palette = true,
				long_message_to_split = true,
				inc_rename = false,
				lsp_doc_border = false,
			},
		},
		dependencies = {
			"MunifTanjim/nui.nvim",
			"rcarriga/nvim-notify",
		},
	},
	{
		"kylechui/nvim-surround",
		version = "*",
		event = "VeryLazy",
		config = function()
			require("nvim-surround").setup({})
		end,
	},
	{
		"EdenEast/nightfox.nvim",
		config = function()
			require("nightfox").setup({
				options = {
					compile_path = vim.fn.stdpath("cache") .. "/nightfox",
					compile_file_suffix = "_compiled",
					transparent = true,
					terminal_colors = true,
					dim_inactive = false,
					module_default = true,
					colorblind = {
						enable = false,
						simulate_only = false,
						severity = {
							protan = 0,
							deutan = 0,
							tritan = 0,
						},
					},
					styles = {
						comments = "NONE",
						conditionals = "NONE",
						constants = "NONE",
						functions = "NONE",
						keywords = "NONE",
						numbers = "NONE",
						operators = "NONE",
						strings = "NONE",
						types = "NONE",
						variables = "NONE",
					},
					inverse = {
						match_paren = false,
						visual = false,
						search = false,
					},
				},
				palettes = {},
				specs = {},
				groups = {},
			})
		end,
	},

	-- TailwindCSS Related Tools
	{
		"laytan/tailwind-sorter.nvim",
		dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-lua/plenary.nvim" },
		build = "cd formatter && npm ci && npm run build",
		config = function()
			require("tailwind-sorter").setup({
				on_save_enabled = true, -- If `true`, automatically enables on save sorting.
				on_save_pattern = {
					"*.html",
					"*.js",
					"*.jsx",
					"*.tsx",
					"*.twig",
					"*.hbs",
					"*.php",
					"*.heex",
					"*.astro",
					"*.vue",
				}, -- The file patterns to watch and sort.
				node_path = "node",
				trim_spaces = true, -- If `true`, trim any extra spaces after sorting.
			})
		end,
	},
	{
		"luckasRanarison/tailwind-tools.nvim",
		name = "tailwind-tools",
		build = ":UpdateRemotePlugins",
		dependencies = {
			"nvim-treesitter/nvim-treesitter",
			"nvim-telescope/telescope.nvim", -- optional
			"neovim/nvim-lspconfig", -- optional
		},
		opts = {
			extension = {
				patterns = {
					{ "cva\\(([^)]*)\\)", "[\"'`]([^\"'`]*).*?[\"'`]" },
					{ "cx\\(([^)]*)\\)", "(?:'|\"|`)([^']*)(?:'|\"|`)" },
				},
			},
		},
	},

	-- LSP Management and Setup
	{
		"williamboman/mason.nvim",
		cmd = "Mason", -- Lazy load with command
		build = ":MasonUpdate", -- Recommended build step for Mason
		opts = {}, -- This calls require("mason").setup({})
	},
	{
		"williamboman/mason-lspconfig.nvim",
		dependencies = { "williamboman/mason.nvim" }, -- Explicitly depends on mason.nvim
		event = "BufReadPre", -- Load early enough for LSP
		config = function()
			local handlers = require("lsp.handlers") -- Load handlers early
			require("mason-lspconfig").setup({
				ensure_installed = {
					"cssls",
					"pyright",
					"emmet_ls",
					"sqlls",
					"intelephense",
					"gopls",
					"vtsls",
					"jdtls",
				},
				handlers = {
					function(server_name)
						-- This handler ensures default on_attach and capabilities for all servers
						require("lspconfig")[server_name].setup({
							on_attach = handlers.on_attach,
							capabilities = handlers.capabilities,
						})
					end,
				},
			})
		end,
	},
	{
		"mfussenegger/nvim-dap",
		dependencies = {
			"rcarriga/nvim-dap-ui",
			"nvim-neotest/nvim-nio",
			"theHamsta/nvim-dap-virtual-text",
		},
		config = function()
			local dap = require("dap")
			local ui = require("dapui")

			ui.setup()

			vim.keymap.set("n", "<leader>b", dap.toggle_breakpoint, { desc = "Add breakpoint at line" })
			vim.keymap.set("n", "<leader>gb", dap.run_to_cursor)
			vim.keymap.set("n", "<leader>ds", function()
				local widgets = dap.ui.widgets
				local sidebar = widgets.sidebar(widgets.scopes)
				sidebar.open()
			end, { desc = "Open debugging sidebar" })

			vim.keymap.set("n", "<F1>", dap.continue, { desc = "Dap continue" })
			vim.keymap.set("n", "<F2>", dap.step_into, { desc = "Dap step into" })
			vim.keymap.set("n", "<F3>", dap.step_over, { desc = "Dap step over" })
			vim.keymap.set("n", "<F4>", dap.step_out, { desc = "Dap step out" })
			vim.keymap.set("n", "<F5>", dap.step_back, { desc = "Dap step back" })
			vim.keymap.set("n", "<F12>", dap.restart, { desc = "Dap restart" })

			dap.listeners.before.attach.dapui_config = function()
				ui.open()
			end
			dap.listeners.before.launch.dapui_config = function()
				ui.open()
			end
			dap.listeners.before.event_terminated.dapui_config = function()
				ui.close()
			end
			dap.listeners.before.event_exited.dapui_config = function()
				ui.close()
			end
		end,
	},
	{
		"dreamsofcode-io/nvim-dap-go",
		ft = "go",
		dependencies = {
			"mfussenegger/nvim-dap",
		},
		config = function(_, opts)
			require("dap-go").setup(opts)
		end,
	},
	{
		"neovim/nvim-lspconfig",
		dependencies = {
			"williamboman/mason-lspconfig.nvim", -- Explicitly depends on mason-lspconfig being set up
			"hrsh7th/cmp-nvim-lsp",
		},
		event = "BufReadPre", -- Load early for LSP
		config = function()
			local lspconfig = require("lspconfig")
			local handlers = require("lsp.handlers")
			local capabilities = handlers.capabilities

			-- These will OVERRIDE or EXTEND the basic setup done by mason-lspconfig's handler.
			handlers.setup(lspconfig, handlers.on_attach, capabilities)
		end,
	},

	{
		"ray-x/lsp_signature.nvim",
		event = "InsertEnter",
		opts = {},
	},
	{
		"mfussenegger/nvim-jdtls",
		ft = { "java" },
	},
	{
		"stevearc/conform.nvim",
		lazy = true,
		event = { "BufWritePre" },
		cmd = { "ConformInfo" },
		keys = {
			{
				"<leader>fm",
				function()
					require("conform").format({ async = true, lsp_fallback = true })
				end,
				mode = "",
				desc = "Format buffer",
			},
		},
		opts = {
			formatters_by_ft = {
				php = { "php-cs-fixer" },
			},
			formatters = {
				["php-cs-fixer"] = {
					command = "php-cs-fixer",
					args = {
						"fix",
						"--rules=@PSR12",
						"$FILENAME",
					},
					stdin = false,
				},
			},
			notify_on_error = true,
			format_on_save = {
				timeout_ms = 500,
				lsp_fallback = true,
			},
		},
	},
	-- None-LS configuration
	{
		"nvimtools/none-ls.nvim",
		dependencies = { "mason.nvim" },
		event = "BufReadPre",
		config = function()
			require("lsp.none-ls")
		end,
	},
	require("plugins.alpha"),
}, {})
