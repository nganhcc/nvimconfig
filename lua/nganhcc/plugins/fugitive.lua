return {
	"tpope/vim-fugitive",
	keys = {

		-- Open Git status buffer
		{ "<leader>gs", ":Gstatus<CR>", desc = "Git status" },
		-- Git diff for current file
		{ "<leader>gd", ":Gdiff<CR>", desc = "Git diff" },
		-- Commit staged changes
		{ "<leader>gc", ":Gcommit<CR>", desc = "Git commit" },
		-- Blame current file
		{ "<leader>gb", ":Gblame<CR>", desc = "Git blame current file" },
		-- Show Git log
		{ "<leader>gl", ":Glog<CR>", desc = "Git log" },
		-- Optional: status in split
		{ "<leader>gS", ":Gstatus<CR>", desc = "Git status (split)" },
	},
	config = function()
		-- Optional: more custom commands can be added here
		-- Example: Toggle blame inline
		vim.keymap.set("n", "<leader>hB", ":Git blame<CR>", { desc = "Toggle Git blame" })
	end,
}
