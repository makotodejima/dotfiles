vim.g.mapleader = " "

-- Save and quit
vim.keymap.set("n", "<leader>w", ":up")
vim.keymap.set("n", "<leader>q", ":q")
vim.keymap.set("n", "<leader>wq", ":wq")

-- Remove last highlight
vim.keymap.set("n", "<leader>l", "<cmd>noh<cr>")

-- Quickfixlist
vim.keymap.set("n", "]q", ":cnext<CR>zz")
vim.keymap.set("n", "[q", ":cprev<CR>zz")
vim.keymap.set("n", "[Q", ":<C-u>cfirst<CR>zz")
vim.keymap.set("n", "]Q", ":<C-u>clast<CR>zz")

-- Move line up/down
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")

-- Select same lines after >ed
vim.keymap.set("v", ">>", ">gv")
vim.keymap.set("v", "<<", "<gv")

vim.keymap.set("n", "Y", "y$")

vim.keymap.set("i", ",", ",<C-g>u")
vim.keymap.set("i", ".", ".<C-g>u")

vim.keymap.set("n", "<leader>yy", [["+yy]])
vim.keymap.set("n", "<leader>Y", [["+y$]])
vim.keymap.set("v", "<leader>y", [["+y]])
vim.keymap.set("n", "<leader>p", [["+p]])
vim.keymap.set("v", "<leader>p", [["+p]])
vim.keymap.set("v", "<leader>jp", [["_dP]])

vim.keymap.set("v", "<leader>s", ":sort<CR>")

vim.keymap.set("n", "<leader>hs", ":split<CR>")
vim.keymap.set("n", "<leader>vs", ":vsplit<CR>")

vim.keymap.set("n", "<leader>cp", ":let @+ = expand('%')<CR>")

vim.keymap.set("t", "<C-q>", [[<C-\><C-n>]])

vim.keymap.set("n", "<leader>f", ":lua vim.lsp.buf.format()<CR>")

-- Copy current file path with line number to clipboard
vim.keymap.set("n", "<leader>cl", function()
  local filepath = vim.fn.expand("%")
  local line = vim.fn.line(".")
  vim.fn.setreg("+", "@" .. filepath .. "#L" .. line)
end)

-- Copy selected lines file path with line numbers to clipboard
vim.keymap.set("v", "<leader>cl", function()
  local filepath = vim.fn.expand("%")
  local start_line = vim.fn.line("v")
  local end_line = vim.fn.line(".")

  if start_line > end_line then
    start_line, end_line = end_line, start_line
  end

  if start_line == end_line then
    vim.fn.setreg("+", "@" .. filepath .. "#L" .. start_line)
  else
    vim.fn.setreg("+", "@" .. filepath .. "#L" .. start_line .. "-" .. end_line)
  end
end)

-- Terminal mode mappings for tmux navigation
-- vim.keymap.set("t", "<C-h>", [[<C-\><C-n><cmd>lua require("tmux").move_left()<CR>]], { silent = true })
-- vim.keymap.set("t", "<C-j>", [[<C-\><C-n><cmd>lua require("tmux").move_bottom()<CR>]], { silent = true })
-- vim.keymap.set("t", "<C-k>", [[<C-\><C-n><cmd>lua require("tmux").move_top()<CR>]], { silent = true })
-- vim.keymap.set("t", "<C-l>", [[<C-\><C-n><cmd>lua require("tmux").move_right()<CR>]], { silent = true })
