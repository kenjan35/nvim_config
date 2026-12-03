vim.g.mapleader = " "

local keymap = vim.keymap

-- Normal mode: moves lines
keymap.set("n", "<A-j>", ":m .+1<CR>==", { desc = "Move line down" })
keymap.set("n", "<A-k>", ":m .-2<CR>==", { desc = "Move line up" })

-- Visual mode: moves lines
keymap.set("v", "<A-j>", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
keymap.set("v", "<A-k>", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

-- Confirmation on quitting if a file is not saved
keymap.set("i", "<C-s>", "<Esc>:w<CR>", { desc = "Saving all" })
keymap.set("n", "<C-s>", ":w<CR>", { desc = "Saving all in normal" })
keymap.set("n", "<S-e>", ":wq<CR>", { desc = "Save and exit" })
keymap.set("n", "<S-q>", ":q!<CR>", { desc = "Exit without saving" })

-- Window navigation
keymap.set('n', '<C-h>', '<C-w>h', { desc = 'Go to Left Window' })
keymap.set('n', '<C-j>', '<C-w>j', { desc = 'Go to Lower Window' })
keymap.set('n', '<C-k>', '<C-w>k', { desc = 'Go to Upper Window' })
keymap.set('n', '<C-l>', '<C-w>l', { desc = 'Go to Right Window' })

-- Split windows
keymap.set('n', '<leader>sv', '<C-w>v', { desc = 'Split Window Vertically' })
keymap.set('n', '<leader>sh', '<C-w>s', { desc = 'Split Window Horizontally' })
keymap.set('n', '<leader>se', '<C-w>=', { desc = 'Make Splits Equal Size' })
keymap.set('n', '<leader>sx', '<cmd>close<cr>', { desc = 'Close Current Split' })

-- Replace all instances of the word under the cursor
keymap.set("n", "<leader>ra", [[:%s/\<<C-r><C-w>\>/]], { desc = "Replace all instances of word under cursor" })

-- Buffer Navigation
keymap.set("n", "<S-l>", ":bnext<CR>", { desc = "Next Buffer" }) -- Shift + l
keymap.set("n", "<S-h>", ":bprevious<CR>", { desc = "Previous Buffer" }) -- Shift + h

-- Clear search highlights with Escape
keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlights" })


