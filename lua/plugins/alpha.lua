local function get_all_files_in_dir(dir)
	local files = {}
	local scan = vim.fn.globpath(dir, "**/*.lua", true, true)
	for _, file in ipairs(scan) do
		table.insert(files, file)
	end
	return files
end

local function load_random_header()
	math.randomseed(os.time())
	local header_folder = vim.fn.stdpath("config") .. "/lua/custom/header_img/"
	local files = get_all_files_in_dir(header_folder)

	if #files == 0 then
		return nil
	end

	local random_file = files[math.random(#files)]
	local relative_path = random_file:sub(#header_folder + 1)
	local module_name = "custom.header_img." .. relative_path:gsub("/", "."):gsub("\\", "."):gsub("%.lua$", "")

	package.loaded[module_name] = nil

	local ok, module = pcall(require, module_name)
	if ok and module.header then
		return module.header
	else
		return nil
	end
end

return {
	"goolord/alpha-nvim",
	event = "VimEnter",
	config = function()
		local alpha = require("alpha")
		local dashboard = require("alpha.themes.dashboard")
		_Gopts = {
			position = "center",
			hl = "Type",
			wrap = "overflow",
		}

		local function change_header()
			local new_header = load_random_header()
			if new_header then
				dashboard.config.layout[2] = new_header
				vim.cmd("AlphaRedraw")
			else
				print("No images inside header_img folder.")
			end
		end

		local header = load_random_header()

		if header then
			dashboard.config.layout[2] = header
		else
			print("No images inside header_img folder.")
		end

		dashboard.section.buttons.val = {
			dashboard.button("w", "🖌️ Change header image", function()
				change_header()
			end),
			dashboard.button("r", "⌛ Recent files", ":Telescope oldfiles <CR>"),
			dashboard.button("n", "📄 New file", "<CMD>ene<CR>"),
			dashboard.button("f", "🔍 Find file", "<CMD>Telescope find_files<CR>"),
			dashboard.button("g", "🔎 Live grep", "<CMD>Telescope live_grep<CR>"),
			dashboard.button("u", "🔌 Update plugins", "<cmd>Lazy update<CR>"),
			dashboard.button("o", "🕘 Open recent", "<CMD>Telescope oldfiles<CR>"),
			dashboard.button("c", "🛠️ Settings", ":e $HOME/.config/nvim/init.lua<CR>"),
			dashboard.button("t", "💻 Terminal Settings", ":e $HOME/.config/wezterm/wezterm.lua<CR>"),
			dashboard.button("q", "❌ Quit", "<CMD>qa<CR>"),
		}

		dashboard.config.layout = {
			{ type = "padding", val = 1 },
			header,
			{ type = "padding", val = 2 },
			{
				type = "group",
				val = dashboard.section.buttons.val,
				opts = { spacing = 1 },
			},
			{ type = "padding", val = 2 },
			dashboard.section.footer,
		}

		vim.api.nvim_create_autocmd("User", {
			pattern = "LazyVimStarted",
			desc = "Add Alpha dashboard footer",
			once = true,
			callback = function()
				dashboard.section.footer.val = {
					" ",
					'"As iron sharpens iron, So a man sharpens the countenance of his friend."',
					" ",
				}
				dashboard.section.header.opts.hl = "DashboardFooter"
				pcall(vim.cmd.AlphaRedraw)
			end,
		})

		dashboard.opts.opts.noautocmd = true
		alpha.setup(dashboard.opts)
	end,
}
