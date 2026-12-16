local banners = require("plugins.welcome_banners")
local max = math.max
local floor = math.floor

local start_time = vim.g.start_time
local M = {}

local config = {
  quotes = false,
  random_banner = false,
  default_banners = false,
  custom_banners = {},
  style = 'default',
  banner = [[
███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗
████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║
██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║
██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║
██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║
╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝
]],
  options = {
    { key = "e", cmd = '<cmd>enew<cr>', desc = "New File" },
    { key = "c", cmd = function() vim.cmd.edit(vim.fn.stdpath("config")) end, desc = "Edit Config" },
    { key = "q", cmd = '<cmd>qa<cr>', desc = "Quit" },
  },
}

function M.setup(opts)
  config = vim.tbl_deep_extend("force", config, opts or {})
end

local function get_banner(name)
  name = name or ""
  local banner
  if name == "" then
    print(#banners)
    banner = banners[math.random(#banners)]
  else
    banner = banners[name] or banners.default
  end
  return banner
end

local function center_screen(buf)
  buf = buf or 0
  local width = vim.api.nvim_win_get_width(buf)
  local height = vim.api.nvim_win_get_height(buf)
  local options = config.options
  local banner
  if config.random_banner then
    banner = get_banner()
  else
    banner = config.banner
  end

  local b_lines = {}
  if type(banner) == "string" then
    for line in banner:gmatch("[^\r\n]+") do
      b_lines[#b_lines+1] = line
    end
  end

  local max_width = 0
  for _, line in ipairs(b_lines) do
    max_width = max(max_width, vim.fn.strdisplaywidth(line))
  end

  local padw = max(0, math.floor((width - max_width) / 2))
  local padh = floor((height - #b_lines - #options - 1) / 2)
  local prefix = string.rep(" ", padw)

  local centered = {}
  for _ = 1, max(0, padh) do
    centered[#centered+1] = ""
  end
  for _, line in ipairs(b_lines) do
    centered[#centered + 1] = prefix .. line
  end
  for _ = 1, 2 do
    centered[#centered+1] = ""
  end
  local menu = {}
  local menu_width = 0
  for _, line in ipairs(options) do
    menu[#menu+1] = string.format("[%s]\t%s", line.key, line.desc)
    menu_width = max(menu_width, vim.fn.strdisplaywidth(menu[#menu]))
  end
  local menu_prefix = string.rep(" ", max(0, floor((width - menu_width) / 2)))
  for _, line in ipairs(menu) do
    centered[#centered+1] = menu_prefix .. line
  end
  for _ = 1, 6 do
    centered[#centered+1] = ""
  end
  local end_time = vim.fn.reltime()
  local boot_time = vim.fn.reltimestr(vim.fn.reltime(start_time, end_time))
  boot_time = "Loaded in ... " .. boot_time .. " microsecs."
  local boot_prefix = string.rep(" ", max(0, floor((width - #boot_time) / 2)))
  centered[#centered+1] = boot_prefix .. boot_time

  return centered
end

local function show_welcome()
  -- Only run when opening nvim without file arguments or stdin
  if vim.fn.argc() > 0 or vim.fn.line2byte('$') ~= -1 then
    return
  end

-- Disable the default intro message
  vim.opt.shortmess:append('I')

  local buf = vim.api.nvim_get_current_buf()

  -- Configure as a non-modifiable scratch buffer
  vim.bo[buf].buftype = 'nofile'
  vim.bo[buf].bufhidden = 'wipe'
  vim.bo[buf].swapfile = false
  vim.bo[buf].filetype = 'welcome'

  vim.opt_local.number = false
  vim.opt_local.relativenumber = false
  vim.opt_local.cursorline = false
  vim.opt_local.signcolumn = 'no'

  local buf_id = vim.fn.bufwinid(buf)
  local lines = center_screen(buf_id)

  -- Write lines and lock the buffer
  vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)
  vim.bo[buf].modifiable = false

  -- Add buffer-local shortcuts
  local opts = { buffer = buf, silent = true, nowait = true }
  for _, line in ipairs(config.options) do
    vim.keymap.set('n', line.key, line.cmd, opts)
  end
end

vim.api.nvim_create_autocmd('VimEnter', {
  group = vim.api.nvim_create_augroup('WelcomePage', { clear = true }),
  once = true,
  callback = show_welcome,
})

-- return M
