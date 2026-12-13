local opts = { noremap = true, silent = true }

local keymap = vim.keymap.set

-- Move line or visually selected block (Alt + j/k)
keymap("i", "<A-j>", "<Esc>:m .+1<CR>==gi", opts)
keymap("i", "<A-k>", "<Esc>:m .-2<CR>==gi", opts)
keymap("v", "<A-j>", ":m '>+1<CR>gv=gv", opts)
keymap("v", "<A-k>", ":m '<-2<CR>gv=gv", opts)

-- Move split panes (Alt + h/j/k/l)
keymap("n", "<A-h>", "<C-w>H", opts)
keymap("n", "<A-j>", "<C-w>J", opts)
keymap("n", "<A-k>", "<C-w>K", opts)
keymap("n", "<A-l>", "<C-w>L", opts)

-- Move between panes (Ctrl + h/j/k/l)
keymap("n", "<C-h>", "<C-w>h", opts)
keymap("n", "<C-j>", "<C-w>j", opts)
keymap("n", "<C-k>", "<C-w>k", opts)
keymap("n", "<C-l>", "<C-w>l", opts)

-- Clear search highlight on <Esc>
keymap("n", "<Esc>", "<cmd>nohlsearch<CR>", { silent = true, desc = "Clear search highlight" })

-- Toggle spell checking
keymap("n", "<C-p>", "<cmd>set spell!<CR>", { silent = true, desc = "Toggle spell checking" })
keymap("i", "<C-p>", "<C-O><cmd>set spell!<CR>", { silent = true, desc = "Toggle spell checking" })

--local ls = require("luasnip")
--keymap({ "i" }, "<C-K>", function()
--	ls.expand()
--end, { silent = true })
--keymap({ "i", "s" }, "<C-L>", function()
--	ls.jump(1)
--end, { silent = true })
--keymap({ "i", "s" }, "<C-J>", function()
--	ls.jump(-1)
--end, { silent = true })
--
--keymap({ "i", "s" }, "<C-E>", function()
--	if ls.choice_active() then
--		ls.change_choice(1)
--	end
--end, { silent = true })
