op_require = _G.optional_require
local oil = op_require("oil")

if oil then
  oil.setup({
    default_file_explorer = true,
    win_options = {
      wrap = true,
    },
    delete_to_trash = true,
    skip_confirm_for_simple_edits = true,
    view_options = {
      show_hidden = true,
    },
    git = {
      -- Return true to automatically git add/mv/rm files
      add = function(path)
        return false
      end,
      mv = function(src_path, dest_path)
        return true
      end,
      rm = function(path)
        return true
      end,
    },
    float = {
      preview_split = "right",
    },
  })

  vim.keymap.set("n", "-", ":Oil<CR>")
end
