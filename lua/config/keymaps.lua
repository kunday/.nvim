-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

local map = vim.keymap.set

local function root()
  local ok, lazyvim = pcall(require, "lazyvim.util")
  return ok and lazyvim.root() or vim.uv.cwd()
end

map("n", "<localleader>nt", function()
  Snacks.explorer({ cwd = root() })
end, { desc = "Toggle file tree" })

map("n", "<localleader>fb", function()
  Snacks.picker.buffers()
end, { desc = "Find buffers" })

map("n", "<localleader>nh", "<cmd>nohlsearch<cr>", { desc = "Clear search highlight" })
map("n", "<localleader>q", "<cmd>qa<cr>", { desc = "Quit all" })
map("n", "<localleader>wq", "<cmd>wqa<cr>", { desc = "Write and quit all" })
map("n", "<localleader>tw", "<cmd>edit ~/todo.taskpaper<cr>", { desc = "Open TaskPaper file" })

map("n", "<c-p>", LazyVim.pick("files"), { desc = "Find files" })

map("n", "<localleader>t", "<cmd>TestFile<cr>", { desc = "Run current spec file" })
map("n", "<localleader>s", "<cmd>TestNearest<cr>", { desc = "Run nearest spec" })
map("n", "<localleader>l", "<cmd>TestLast<cr>", { desc = "Run last spec" })
map("n", "<localleader>a", "<cmd>TestSuite<cr>", { desc = "Run all specs" })
