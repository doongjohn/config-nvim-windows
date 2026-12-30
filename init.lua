os.setlocale("en_US.UTF8")

if os.getenv("MSYS") then
	vim.o.shell = "cmd.exe"
	vim.o.shellcmdflag = "/s /c"
end

-- general options
vim.o.exrc = true
vim.o.belloff = "all"
vim.o.clipboard = "unnamedplus"
vim.o.mouse = "a"
vim.o.wrap = false
vim.o.number = true
vim.o.signcolumn = "yes:1"
vim.o.laststatus = 3
vim.o.showmode = false
vim.o.syntax = "on"
vim.o.sidescrolloff = 10
vim.o.jumpoptions = "stack,view"
vim.o.ffs = "unix,dos"

-- https://github.com/nvim-telescope/telescope.nvim/issues/2446#issuecomment-4766593245
vim.o.isfname = vim.o.isfname .. ",(,)"

-- disable intro
vim.opt.shortmess:append("I")

-- 2 spaces indentation
vim.o.tabstop = 2
vim.o.shiftwidth = 2
vim.o.expandtab = true

-- show whitespace
vim.o.list = true
vim.opt.listchars:append({
	trail = "·",
	tab = "  ",
})

-- split options
vim.o.splitright = true
vim.o.splitbelow = true
vim.o.splitkeep = "screen"
vim.opt.fillchars:append({
	horiz = "━",
	horizup = "┻",
	horizdown = "┳",
	vert = "┃",
	vertleft = "┫",
	vertright = "┣",
	verthoriz = "╋",
	eob = " ",
})

-- diagnostic options
vim.diagnostic.config({
	virtual_text = true,
	underline = true,
	update_in_insert = false,
	severity_sort = true,
	signs = {
		text = {
			[vim.diagnostic.severity.ERROR] = "󰅚 ",
			[vim.diagnostic.severity.WARN] = "󰀪 ",
			[vim.diagnostic.severity.INFO] = "󰋽 ",
			[vim.diagnostic.severity.HINT] = "󰌶 ",
		},
		numhl = {
			[vim.diagnostic.severity.ERROR] = "DiagnosticError",
			[vim.diagnostic.severity.WARN] = "DiagnosticWarn",
			[vim.diagnostic.severity.INFO] = "DiagnosticInfo",
			[vim.diagnostic.severity.HINT] = "DiagnosticHint",
		},
	},
})

require("vim._core.ui2").enable({
	enable = true,
	msg = {
		targets = "cmd",
		msg = {
			height = 1,
		},
	},
})

-- leader key
vim.g.maplocalleader = ","

-- config augroup
vim.api.nvim_create_augroup("config", { clear = true })

-- highlight yanked/put text
vim.api.nvim_create_autocmd({ "TextYankPost", "TextPutPost" }, {
	group = "config",
	callback = function()
		vim.hl.hl_op({ higroup = "DiffText" })
	end,
})

-- enable cursorline for quick fix
vim.api.nvim_create_autocmd("FileType", {
	group = "config",
	pattern = "qf",
	callback = function()
		vim.opt_local.cursorline = true
	end,
})

-- modules
require("globals")
require("filetypes")
require("colorscheme")
require("winbar")
require("keymaps")
require("multiterm")

-- setup lazy nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
	local lazyrepo = "https://github.com/folke/lazy.nvim.git"
	local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
	if vim.v.shell_error ~= 0 then
		vim.api.nvim_echo({
			{ "Failed to clone lazy.nvim:\n", "ErrorMsg" },
			{ out, "WarningMsg" },
			{ "\nPress any key to exit..." },
		}, true, {})
		vim.fn.getchar()
		os.exit(1)
	end
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
	spec = {
		{ import = "plugins" },
	},
	ui = {
		backdrop = 100,
	},
	change_detection = {
		notify = false,
	},
	rocks = {
		enabled = false,
	},
	defaults = {
		lazy = true,
	},
	install = {
		colorscheme = { "rose-pine" },
	},
	performance = {
		rtp = {
			reset = true,
			disabled_plugins = {
				"gzip",
				"matchit",
				"matchparen",
				"netrwPlugin",
				"tarPlugin",
				"tohtml",
				"tutor",
				"zipPlugin",
			},
		},
	},
})

-- colorscheme
vim.o.background = "dark"
vim.cmd("colorscheme rose-pine")
