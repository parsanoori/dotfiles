--require("config.lazy") -- package manager
import = "plugins"
require("config")
require("keymap")
import = "plug-confs"

local function require_all(subfolder)
  -- Find the absolute path to your config folder's subfolder
  local config_path = vim.fn.stdpath("config") .. "/lua/" .. subfolder

  -- Check if the directory exists before scanning
  if vim.fn.isdirectory(config_path) == 1 then
    for name, type in vim.fs.dir(config_path) do
      -- Only require actual .lua files (ignores folders, READMEs, etc.)
      if type == "file" and name:match("%.lua$") then
        local module_name = name:gsub("%.lua$", "")
        require(subfolder .. "." .. module_name)
      end
    end
  end
end

-- Usage: If your files are in ~/.config/nvim/lua/my_settings/
require_all("plugins")
