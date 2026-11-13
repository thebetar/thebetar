-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- VSCode-style "search in files" (Ctrl+Shift+F). <A-f> is a fallback for terminals
-- that can't tell Ctrl+Shift+F apart from Ctrl+F.
local function grep_all()
  Snacks.picker.grep({ hidden = true })
end
vim.keymap.set({ "n", "i", "v" }, "<C-S-f>", grep_all, { desc = "Search in files" })
vim.keymap.set({ "n", "i", "v" }, "<A-f>", grep_all, { desc = "Search in files" })
