vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.scrolloff = 15

if vim.fn.exists("+scrolloffpad") == 1 then
	vim.opt.scrolloffpad = 1
end

vim.opt.cursorline = true
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.undofile = true
vim.cmd("set signcolumn&")

vim.opt.wrap = true
vim.opt.linebreak = true

vim.lsp.enable({ "ruff", "clangd" })

vim.api.nvim_create_user_command("GlowPager", function(opts)
	local command = { "glow", "-p" }
	if opts.args ~= "" then
		table.insert(command, opts.args)
	end

	vim.cmd("botright new")
	vim.fn.jobstart(command, { term = true })
	vim.opt_local.scrolloff = 0
	vim.cmd("startinsert")
end, { nargs = "?", complete = "file" })

-- sidebar
vim.pack.add({ "https://github.com/nvim-tree/nvim-tree.lua" })

require("nvim-tree").setup({
	renderer = {
		icons = {
			show = { folder = true, file = true, folder_arrow = true },
			glyphs = {
				folder = {
					arrow_closed = ">",
					arrow_open = "v",
					default = "[D]",
					open = "[D]",
					empty = "[D]",
					empty_open = "[D]",
					symlink = "[L]",
					symlink_open = "[L]",
				},
			},
		},
	},
	hijack_netrw = false,
	hijack_directories = { enable = false },
	view = {
		side = "left",
		width = 30,
		number = true,
		relativenumber = true,
	},
	actions = {
		open_file = {
			quit_on_open = false,
			window_picker = { enable = false },
		},
	},
})

vim.keymap.set("n", "<leader>e", "<cmd>NvimTreeToggle<CR>", { desc = "Toggle file sidebar" })

require("mini.icons").setup({
	file = {
		["README.md"] = { glyph = "M", hl = "MiniIconsYellow" },
	},
	filetype = {
		bash = { glyph = "$", hl = "MiniIconsGreen" },
		sh = { glyph = "$", hl = "MiniIconsGrey" },
		c = { glyph = "C", hl = "MiniIconsBlue" },
	},
})
