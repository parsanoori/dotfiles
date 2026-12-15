vim.pack.add({ "https://github.com/MeanderingProgrammer/render-markdown.nvim" })

require("render-markdown").setup({})

vim.keymap.set("n", "<leader>md", "<cmd>RenderMarkdown toggle<CR>", {
  silent = true,
  desc = "Toggle Markdown rendering",
})
