vim.g.start_time = vim.fn.reltime()

require('core')

local isNix = vim.g.nix_info_plugin_name ~= nil

if not isNix then
  require("plugins.pack")
end

require('plugins')
