return {
	{
		"nvim-neo-tree/neo-tree.nvim",
		branch = "v3.x",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"MunifTanjim/nui.nvim",
			"nvim-tree/nvim-web-devicons", -- optional, but recommended
		},
		opts = {
			default_component_configs = {
				git_status = {
					symbols = {
						modified = "", -- вместо пустого квадрата
						unstaged = "  ", -- или замените на "M" / ""
						staged = "",
						untracked = "",
					},
				},
			},
		},
		lazy = false, -- neo-tree will lazily load itself
	},
}
