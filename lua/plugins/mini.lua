-- NOTE: mini.files (file explorer that works great alongside oil)
local mini_files = require("mini.files")
mini_files.setup({
    mappings = {
        go_in = "<CR>", -- Map both Enter and L to enter directories or open files
        go_in_plus = "L",
        go_out = "-",
        go_out_plus = "H",
    },
})
vim.keymap.set("n", "<leader>ee", "<cmd>lua MiniFiles.open()<CR>", { desc = "Toggle mini file explorer" })
vim.keymap.set("n", "<leader>ef", function()
    mini_files.open(vim.api.nvim_buf_get_name(0), false)
    mini_files.reveal_cwd()
end, { desc = "Toggle into currently opened file" })

-- NOTE: mini.surround
require("mini.surround").setup({
    -- Add custom surroundings to be used on top of builtin ones. For more
    -- information with examples, see `:h MiniSurround.config`.
    custom_surroundings = nil,
    -- Duration (in ms) of highlight when calling `MiniSurround.highlight()`
    highlight_duration = 300,
    -- Module mappings. Use `''` (empty string) to disable one.
    -- INFO:
    -- saiw surround with no whitespace
    -- saw surround with whitespace
    mappings = {
        add = 'sa', -- Add surrounding in Normal and Visual modes
        delete = 'ds', -- Delete surrounding
        find = 'sf', -- Find surrounding (to the right)
        find_left = 'sF', -- Find surrounding (to the left)
        highlight = 'sh', -- Highlight surrounding
        replace = 'ca', -- Replace surrounding
        update_n_lines = 'sn', -- Update `n_lines`
        suffix_last = 'l', -- Suffix to search with "prev" method
        suffix_next = 'n', -- Suffix to search with "next" method
    },
    -- Number of lines within which surrounding is searched
    n_lines = 20,
    -- Whether to respect selection type:
    -- - Place surroundings on separate lines in linewise mode.
    -- - Place surroundings on each line in blockwise mode.
    respect_selection_type = false,
    -- How to search for surrounding (first inside current line, then inside
    -- neighborhood). One of 'cover', 'cover_or_next', 'cover_or_prev',
    -- 'cover_or_nearest', 'next', 'prev', 'nearest'. For more details,
    -- see `:h MiniSurround.config`.
    search_method = 'cover',
    -- Whether to disable showing non-error feedback
    silent = false,
})

-- NOTE: mini.trailspace (get rid of whitespace)
require("mini.trailspace").setup({
    only_in_normal_buffers = true,
})
vim.keymap.set("n", "<leader>cw", function() require("mini.trailspace").trim() end, { desc = "Erase Whitespace" })
-- Ensure highlight never reappears by removing it on CursorMoved
vim.api.nvim_create_autocmd("CursorMoved", {
    pattern = "*",
    callback = function()
        require("mini.trailspace").unhighlight()
    end,
})

-- NOTE: mini.splitjoin (split & join) 
require("mini.splitjoin").setup({
    mappings = { toggle = "" }, -- Disable default mapping
})
vim.keymap.set({ "n", "x" }, "sj", function() require("mini.splitjoin").join() end, { desc = "Join arguments" })
vim.keymap.set({ "n", "x" }, "sk", function() require("mini.splitjoin").split() end, { desc = "Split arguments" })

-- NOTE: mini.comment (currently DISABLED)
-- require("mini.comment").setup({
--     options = {
--         custom_commentstring = function()
--             return require("ts_context_commentstring.internal").calculate_commentstring() or vim.bo.commentstring
--         end,
--     },
-- })

-- NOTE: mini.pairs (autopairs)
require("mini.pairs").setup()

-- NOTE: mini.sessions
require("mini.sessions").setup()

-- NOTE: mini.starter Custom Dashboard
local headers = require("plugins.custom_headers")
local get_random_header = function()
  local random_header = math.random(#headers)
  return headers[random_header]
end

-- local quotes = require("plugins.random_quote.quotes")
-- local get_random_quote = function()
--   local nquotes = #quotes
--   local random_quote_num = math.random(nquotes)
--   local quote = quotes[random_quote_num]
--
--   return quote
-- end
-- quotes = nil

local starter = require("mini.starter")
starter.setup({
  items = {
    { name = "Browse Current Working Directory", action = "Oil", section = "Quick Options"},
    { name = "Config", action = "cd ~/Appdata/Local/nvim/ | Oil", section = "Quick Options" },
    { name = "Find Files", action = function() require("fff").find_files() end, section = "Quick Options" },
    { name = "Grep", action = function() require("fff").live_grep() end, section = "Quick Options" },
    -- { name = "Find Files", action = "Telescop", section = "Quick Options"},
    starter.sections.recent_files(5, false),
  },
  header = function()
    return get_random_header()
  end,
  content_hooks = {
    starter.gen_hook.aligning('center', 'center'),
  },
})
