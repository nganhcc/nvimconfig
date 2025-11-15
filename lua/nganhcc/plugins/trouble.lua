return {
	{
		"folke/trouble.nvim",
		opts = { icons = false }, -- pass setup options here
		config = function()
			local trouble = require("trouble")

			-- Toggle Trouble diagnostics
			vim.keymap.set("n", "<leader>tt", function()
				trouble.toggle("diagnostics")
			end, { desc = "Toggle Trouble diagnostics" })

			-- Go to next diagnostic
			vim.keymap.set("n", "]t", function()
				trouble.next({ skip_groups = true, jump = true })
			end, { desc = "Next Trouble item" })

			-- Go to previous diagnostic
			vim.keymap.set("n", "[t", function()
				trouble.prev({ skip_groups = true, jump = true })
			end, { desc = "Previous Trouble item" })
		end,
	},
}
