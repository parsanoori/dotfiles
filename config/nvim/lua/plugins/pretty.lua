-- a formatting module for different filetypes
vim.pack.add({ "https://github.com/stevearc/conform.nvim" })

require("conform").setup({
	formatters_by_ft = {
		lua = { "stylua" },
		javascript = { "prettierd", "prettier", stop_after_first = true },
		typescript = { "prettierd", "prettier", stop_after_first = true },
		rust = { "rustfmt", lsp_format = "fallback" },
		python = { "isort", "black" },
	},
})

-- Format using \ then c then f
vim.keymap.set("n", "<leader>cf", function()
	require("conform").format()
end, { desc = "Format current file" })
