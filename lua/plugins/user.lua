-- You can also add or configure plugins by creating files in this `plugins/` folder
-- PLEASE REMOVE THE EXAMPLES YOU HAVE NO INTEREST IN BEFORE ENABLING THIS FILE
-- Here are some examples:

---@type LazySpec
return {
  { "neoclide/coc.nvim", branch = "release" },
  -- other plugins
  {
    "mg979/vim-visual-multi",
    -- optional: add custom keybindings or configuration here
    -- config = function()
    --   vim.g.VM_maps = {
    --     ["Find"] = "<C-n>",
    --     -- etc.
    --   }
    -- end,
  },
}
