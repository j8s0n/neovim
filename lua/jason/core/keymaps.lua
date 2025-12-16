vim.g.mapleader = " "

local keymap = vim.keymap -- for conciseness

keymap.set("n", "<leader>nh", ":nohl<CR>", { desc = "Clear search highlights" })

keymap.set("n", "<leader>et", ":terminal<CR>", { desc = "Open a terminal" })

-- increment/decrement numbers
keymap.set("n", "<leader>+", "<C-a>", { desc = "Increment number" }) -- increment
keymap.set("n", "<leader>-", "<C-x>", { desc = "Decrement number" }) -- decrement

-- window management
keymap.set("n", "<leader>sv", "<C-w>v", { desc = "Split window vertically" }) -- split window vertically
keymap.set("n", "<leader>sh", "<C-w>s", { desc = "Split window horizontally" }) -- split window horizontally
keymap.set("n", "<leader>se", "<C-w>=", { desc = "Make splits equal size" }) -- make split windows equal width & height
keymap.set("n", "<leader>sx", "<cmd>close<CR>", { desc = "Close current split" }) -- close current split window
keymap.set("n", "<leader>so", "<C-w>o", { desc = "Close other splits" }) -- close all but current split window

-- tabs
keymap.set("n", "<leader>to", "<cmd>tabnew<CR>", { desc = "Open new tab" }) -- open new tab
keymap.set("n", "<leader>tx", "<cmd>tabclose<CR>", { desc = "Close current tab" }) -- close current tab
keymap.set("n", "<leader>tn", "<cmd>tabn<CR>", { desc = "Go to next tab" }) --  go to next tab
keymap.set("n", "<leader>tp", "<cmd>tabp<CR>", { desc = "Go to previous tab" }) --  go to previous tab
keymap.set("n", "<leader>tf", "<cmd>tabnew %<CR>", { desc = "Open current buffer in new tab" }) --  move current buffer to new tab
keymap.set("n", "<leader>th", ":-tabmove<CR>", { desc = "Move the tab one position left" })
keymap.set("n", "<leader>tl", ":+tabmove<CR>", { desc = "Move the tab one position right" })

-- scroll with ctrl j/k
keymap.set({"n", "i"}, "<C-j>", "<C-e>", { desc = "Scroll down", noremap = true })
keymap.set({"n", "i"}, "<C-k>", "<C-y>", { desc = "Scroll up", noremap = true })

-- make j and k visit wrapped lines
keymap.set("n", "j", "gj", { desc = "Step wrapped lines individually"})
keymap.set("n", "k", "gk", { desc = "Step wrapped lines individually"})
keymap.set("n", "gj", "j", { desc = "Step wrapped lines as single line"})
keymap.set("n", "gk", "k", { desc = "Step wrapped lines as single line"})

keymap.set("n", "<leader>jd", "<C-]>", { desc = "Jump to definition" })
keymap.set("n", "<leader>jb", "<cmd>pop<CR>", { desc = "Pop the jump to definition stack" })
