local map = vim.keymap.set

-- Which-key setup
local wk = require("which-key")

wk.add({
	{ "<leader>f", group = "[F]ind" },
	{
		"<leader>fw",
		function()
			require("telescope.builtin").live_grep()
		end,
		desc = "Live grep",
	},
	{
		"<leader>gf",
		function()
			vim.lsp.buf.format({ async = false })
			vim.cmd.w()
		end,
		desc = "Format and save",
	},
	{ "<leader>hsp", "<CMD>sp<CR>", desc = "Horizontal split pane" },
	{ "<leader>vsp", "<CMD>vsp<CR>", desc = "Vertical split pane" },
}, {
	mode = "n",
})

-- Comfortable Motion Global Variable
vim.g.comfortable_motion_no_default_key_mappings = 1

-- Normal Mode Keymaps
map("n", "<space>ca", function()
	vim.lsp.buf.code_action({ apply = true })
end, bufopts)
map("n", "<leader>q", "<CMD>confirm qa<CR>", { desc = "Quit all" })
map("n", "<leader><Enter>", ":", { desc = "Enter command mode" })
-- map("n", "<C-s>", "<CMD>w<CR>", { desc = "Save current buffer" })
map("n", "<C-b>", "<CMD>NvimTreeToggle<CR>", { desc = "Toggle file tree" })
map(
	"n",
	"<C-p>",
	"<CMD>lua require'telescope.builtin'.find_files({ find_command = {'rg', '--files', '--hidden', '-g', '!.git' }})<CR>",
	{ desc = "Find file including dotfiles" }
)

map("n", "<leader>ff", "<C-s>", { desc = "Open superfile", remap = true })
map("n", "<C-a>", "ggVG", { desc = "Select all" })
map("n", "<C-k>", "<CMD>call comfortable_motion#flick(-50)<CR>", { desc = "Scroll up" })
map("n", "<C-j>", "<CMD>call comfortable_motion#flick(50)<CR>", { desc = "Scroll down" })
map("n", "<C-l>", "<CMD>call comfortable_motion#flick(-150)<CR>", { desc = "Fast scroll up" })
map("n", "<C-h>", "<CMD>call comfortable_motion#flick(150)<CR>", { desc = "Fast scroll down" })
map("n", "<Tab>", "<CMD>bnext<CR>", { desc = "Next buffer" })
map("n", "<S-Tab>", "<CMD>bprev<CR>", { desc = "Previous buffer" })
map("n", "<M-q>", "<CMD>bp|bd #<CR>", { desc = "Close buffer" }) -- <M-q> is Alt+q
map("n", "<M-d>", ":%s/", { desc = "Find and replace" })
map("n", "<C-d>", "*:%s//", { desc = "Replace current word" })
map("n", "<M-z>", "<CMD>set wrap!<CR>", { desc = "Toggle text wrap" })
map("n", "<Esc>", "<CMD>nohlsearch|NoiceDismiss<CR>", { desc = "Dismiss notification" })
map("n", "<M-S-K>", "yyP", { desc = "Copy line up" }) -- <M-S-K> is Alt+Shift+k
map("n", "<M-S-J>", "yyp", { desc = "Copy line down" }) -- <M-S-J> is Alt+Shift+j
map("n", "<M-S-O>", "O<Esc>", { desc = "Insert line up" }) -- <M-S-O> is Alt+Shift+o
map("n", "<M-o>", "o<Esc>", { desc = "Insert line down" }) -- <M-o> is Alt+o
map("n", "d<Enter>", "cc<Esc>", { desc = "Delete current line" })

-- Debugging
-- Go
map("n", "<leader>dgt", function()
	require("dap-go").debug_test()
end, { desc = "Debug go test" })

map("n", "<leader>dgl", function()
	require("dap-go").debug_last()
end, { desc = "Debug last go test" })

-- Insert Mode Keymaps
map("i", "<C-s>", "<CMD>w<CR>", { desc = "Save current buffer" })
map("i", "<C-b>", "<ESC>^i", { desc = "Go to line start" })
map("i", "<C-e>", "<End>", { desc = "Go to line end" })
map("i", "<C-k>", "<Up>", { desc = "Insert mode navigation : up" })
map("i", "<C-j>", "<Down>", { desc = "Insert mode navigation : down" })
map("i", "<C-h>", "<Left>", { desc = "Insert mode navigation : left" })
map("i", "<C-l>", "<Right>", { desc = "Insert mode navigation : right" })
map("i", "<M-S-O>", "<Esc>O", { desc = "Insert line up" })
map("i", "<M-o>", "<Esc>o", { desc = "Insert line down" })

-- Visual Mode Keymaps
map("x", "<leader>p", '"_dP', { desc = "Replace highlighted words with registered entry" })

-- Terminal Mode Keymaps
map("t", "<leader><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })

-- ToggleTerm
map("n", "<C-t>", "<CMD>ToggleTerm<CR>", { desc = "Toggle Terminal" }) -- Requires toggleterm.nvim
local opts = { noremap = true, silent = true }

local Terminal = require("toggleterm.terminal").Terminal

local term1 = Terminal:new({ direction = "horizontal", count = 1 })
local term2 = Terminal:new({ direction = "vertical", count = 2 })
local term3 = Terminal:new({ direction = "float", count = 3 })

function _G.toggle_term1()
	term1:toggle()
end
function _G.toggle_term2()
	term2:toggle()
end
function _G.toggle_term3()
	term3:toggle()
end

-- Normal mode mappings
map("n", "<M-1>", "<cmd>lua toggle_term1()<CR>", opts)
map("n", "<M-2>", "<cmd>lua toggle_term2()<CR>", opts)
map("n", "<M-3>", "<cmd>lua toggle_term3()<CR>", opts)

-- Terminal mode mappings
map("t", "<M-1>", "<cmd>lua toggle_term1()<CR>", opts)
map("t", "<M-2>", "<cmd>lua toggle_term2()<CR>", opts)
map("t", "<M-3>", "<cmd>lua toggle_term3()<CR>", opts)

-- Lazygit
map("n", "<leader>gg", function()
	vim.cmd("LazyGit")
end, { desc = "Open LazyGit" })
