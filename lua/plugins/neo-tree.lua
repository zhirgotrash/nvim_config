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
			filesystem = {
				filtered_items = {
					visible = true, -- показывать скрытые файлы по умолчанию
					hide_dotfiles = false,
					hide_gitignored = false,
					hide_hidden = false, -- полезно для Windows
				},
			},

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
