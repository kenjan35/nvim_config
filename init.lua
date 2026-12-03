local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
vim.opt.rtp:prepend(lazypath)

require("configs.keymaps")
require("configs.options")
require("lazy").setup("plugins", {
	ui = {
		border = "rounded",
		size = {
			width = 0.80,
			height = 0.80,
		},
		wrap = true,
	},
})
