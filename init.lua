-- Load your custom Vimscript configuration
local opt = vim.opt
local cmd = vim.cmd
local vimrc = vim.fn.stdpath("config") .. "/config.vim"
local keymap = vim.fn.stdpath("config") .. "/vim/keymap.vim"

vim.opt.grepprg = "rg --vimgrep --no-heading --smart-case"
vim.opt.grepformat = "%f:%l:%c:%m,%f:%l:%m"
vim.loader.enable(true)
require("vim._core.ui2").enable({
	enable = true
})
if vim.uv.os_uname().sysname == "Windows_NT" then
	vim.o.shell = 'nu'
	vim.o.shellcmdflag = '--error-style plain -c'
	vim.o.shellquote = ""
	vim.o.shellxquote = ""
	vim.o.shelltemp = false
end
-- vim.o.winborder = "rounded"

vim.diagnostic.config({
	virtual_text = true,
	signs = true,
	underline = true,
})

vim.filetype.add({
	extension = {
		lox = 'lox',
		lx = 'lox',
		clox = 'lox',
	},
	pattern = {
		['.env.*'] = 'sh',
	}
})

vim.cmd("so " .. vimrc)
vim.cmd("so " .. keymap)
Transparent = false
require("pack")
require("config")


-- NOTE: vim options
vim.g.mapleader = " "
vim.g.loaded_nvim_dir_plugin = 1
vim.opt.smarttab = true
vim.opt.encoding = "UTF-8"
vim.opt.swapfile = false
vim.opt.cursorline = true
vim.opt.cursorlineopt = "number"
vim.opt.wrap = false
vim.opt.sidescroll = 20
vim.opt.sidescrolloff = 10
vim.opt.list = false
-- opt.guicursor = "r-cr-o:hor20"
vim.opt.guicursor = ""
-- opt.listchars = {}
-- opt.listchars = { tab = "| " }
vim.opt.listchars = { tab = "┆ ", leadmultispace = "┆   " }
-- opt.listchars = { tab = "┆ " }
-- opt.listchars = { tab = "┊ ", leadmultispace = "┊   " }
-- opt.listchars = { tab = "┇ ", space = "" }

-- NOTE: Set Theme
-- cmd.colorscheme("onedark")
-- cmd.colorscheme("tokyodark")
-- cmd.colorscheme("nordic")

-- vim.g.ayucolor = "mirage" -- "mirage" or "dark"
-- cmd.colorscheme("ayu")
cmd.colorscheme("tokyonight-night") -- NOTE:"tokyonight-night", "tokyonight-storm", "tokyonight-day", "tokyonight-moon"
-- cmd.colorscheme("kanagawa") -- NOTE:"kanagawa-dragon", "kanagawa-wave", "kanagawa-lotus"

cmd("set mouse=a")

vim.opt.foldmethod = 'expr'
vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
-- opt.foldtext = "foldtext() .. \" ...\""
-- NOTE: if don't want to use nvim-ufo virtual_text try uncomment below
vim.opt.foldtext = ""
vim.opt.fillchars = "fold:."

vim.opt.foldenable = true
vim.opt.foldlevel = 99
vim.opt.foldlevelstart = 99
vim.opt.foldnestmax = 4

-- cmd("highlight MatchParen guibg=white guifg=black gui=NONE")
-- Get godot jump when create or click script
local gdproj = vim.fs.find('project.godot', { path = vim.fn.getcwd(), upward = true })
if #gdproj > 0 then
	local addr = '/tmp/godot.pipe'
	if vim.uv.os_uname().sysname == "Windows_NT" then
		addr = '127.0.0.1:6004'
		local result = vim.system({ "netstat", "-ano" }, { text = true }):wait()
		if result.code == 0 and result.stdout:find("6004") ~= nil then
			return
		end
	end

	local stats, _, err_name = vim.uv.fs_stat(addr)
	if stats or err_name ~= "ENOENT" then
		return
	end

	vim.fn.serverstart(addr)
end
