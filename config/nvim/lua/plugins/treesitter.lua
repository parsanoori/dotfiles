vim.pack.add({ "https://github.com/nvim-treesitter/nvim-treesitter" })

vim.api.nvim_create_autocmd("FileType", {
	pattern = { "cpp", "c", "lua", "rust", "go", "vim", "html" },
	callback = function(event)
		local started = pcall(vim.treesitter.start, event.buf)
		if started then
			vim.bo[event.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
		end
	end,
})
