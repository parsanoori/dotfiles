-- Line numbers config
-- Tab expanding and related stuff
vim.opt.expandtab = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 0

-- ==========================================
-- General & Compatibility
-- ==========================================
-- Note: 'nocompatible', 'syntax on', 'filetype plugin indent on',
-- and 'ttyfast' are enabled/obsolete by default in Neovim.

local opt = vim.opt
local cmd = vim.cmd
local fn = vim.fn

-- ==========================================
-- Files, Swap & Backup
-- ==========================================
opt.swapfile = false
opt.backupdir = fn.expand("~/.cache/vim")
opt.autochdir = false
opt.autoread = true
vim.o.autowriteall = true

-- Save stuff on ESC after insert leave
vim.api.nvim_create_autocmd("InsertLeave", {
  pattern = "*",
  callback = function()
    -- Only save if the buffer has been modified and is a normal file
    if vim.bo.modified and vim.bo.buftype == "" then
      vim.cmd("silent! write")
    end
  end,
})

-- Persistent Undo
opt.undofile = true
local undodir = fn.stdpath("state") .. "/undo"
if fn.isdirectory(undodir) == 0 then
	fn.mkdir(undodir, "p")
end
opt.undodir = undodir

-- ==========================================
-- Tabs & Indentation
-- ==========================================
opt.tabstop = 4
opt.softtabstop = 4
opt.shiftwidth = 4
opt.expandtab = true
opt.autoindent = true

-- ==========================================
-- UI & Appearance
-- ==========================================
opt.termguicolors = true
opt.number = true
opt.laststatus = 2
opt.wrap = true
opt.linebreak = true
opt.breakindent = true

-- Whitespace display
opt.list = true
opt.listchars = {
	tab = "  ",
	trail = "·",
}

-- Scrolloff
if opt.scrolloff:get() == 0 then
	opt.scrolloff = 1
end
if opt.sidescrolloff:get() == 0 then
	opt.sidescrolloff = 5
end

-- ==========================================
-- Search & Completion
-- ==========================================
opt.hlsearch = true
opt.incsearch = true
opt.ignorecase = true
opt.showmatch = true

opt.wildmenu = true
opt.wildignorecase = true
opt.wildmode = { "longest:full", "full" }
opt.completeopt = { "menuone", "preview" }

-- ==========================================
-- Mouse & Clipboard
-- ==========================================
opt.clipboard = "unnamedplus"
opt.mouse = "a" -- 'mouse=a' overrides 'mouse=v'

-- ==========================================
-- Autocommands
-- ==========================================
-- Hybrid line numbers: relative in active normal mode, absolute elsewhere
local numbertoggle = vim.api.nvim_create_augroup("numbertoggle", { clear = true })

vim.api.nvim_create_autocmd({ "BufEnter", "FocusGained", "InsertLeave", "WinEnter" }, {
	group = numbertoggle,
	callback = function()
		if vim.wo.number and vim.api.nvim_get_mode().mode ~= "i" then
			vim.wo.relativenumber = true
		end
	end,
})

vim.api.nvim_create_autocmd({ "BufLeave", "FocusLost", "InsertEnter", "WinLeave" }, {
	group = numbertoggle,
	callback = function()
		if vim.wo.number then
			vim.wo.relativenumber = false
		end
	end,
})
