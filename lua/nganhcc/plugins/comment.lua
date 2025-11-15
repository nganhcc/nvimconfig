return {
	"numToStr/Comment.nvim",
	config = function()
		require("Comment").setup()
	end,
}
--gcc: comment on the current line
--V visual few lines then gc to comment
