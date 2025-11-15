vim.g.mapleader=" "

local keymap=vim.keymap

-- stay in visual mode after indenting
vim.keymap.set("v", ">", ">gv")
vim.keymap.set("v", "<", "<gv")

keymap.set("n", "<leader>pv", vim.cmd.Ex)
keymap.set("i","jk","<ESC>") 

keymap.set("n", "<leader>nh", ":nohl<CR>", {desc="Clear search highlights"})

keymap.set("n", "<leader>+" ,"<C-a>",{desc="Inc number"})
keymap.set("n", "<leader>-" ,"<C-x>",{desc="Decrease number"})


keymap.set("n", "<leader>sv" ,"<C-w>v",{desc="Split window vertically"})
keymap.set("n", "<leader>sh" ,"<C-w>s",{desc="Split window horizontally"})
keymap.set("n", "<leader>se" ,"<C-w>=",{desc="Make splits equal size"})
keymap.set("n", "<leader>sx" ,"<cmd>close<CR>",{desc="Close current split"})

keymap.set("n", "<leader>to" ,"<cmd>tabnew<CR>",{desc="Open new tab"})
keymap.set("n", "<leader>tx" ,"<cmd>tabclose<CR>",{desc="Close current tab"})
keymap.set("n", "<leader>tn" ,"<cmd>tabn<CR>",{desc="Go to next tab"})
keymap.set("n", "<leader>tp" ,"<cmd>tabp<CR>",{desc="Go to previous tab"})
keymap.set("n", "<leader>tf" ,"<cmd>tabnew %<CR>",{desc="Open current buffer in new tab"})

