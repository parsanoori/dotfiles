assert(vim.fn.has("nvim-0.12") == 1, "These dotfiles require Neovim 0.12 or newer")
local lockfile = vim.fn.stdpath("config") .. "/nvim-pack-lock.json"
local lock = vim.json.decode(table.concat(vim.fn.readfile(lockfile), "\n"))
local plugins = {}
for name, entry in pairs(lock.plugins) do
  plugins[#plugins + 1] = { name = name, src = entry.src, version = entry.rev }
end
vim.pack.add(plugins, { confirm = false, load = false })

local parsers = { "cpp", "c", "lua", "rust", "go", "vim", "html" }
require("nvim-treesitter").install(parsers):wait(300000)
local parser_dir = require("nvim-treesitter.config").get_install_dir("parser")
for _, parser in ipairs(parsers) do
  local path = vim.fs.joinpath(parser_dir, parser .. ".so")
  assert(vim.treesitter.language.add(parser, { path = path }))
end
