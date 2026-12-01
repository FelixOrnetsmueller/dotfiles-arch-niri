local builtin = require("telescope.builtin")
vim.keymap.set("n", "<leader>ff", function()
	builtin.find_files({
		file_ignore_patterns = {
			"%.png$",
			"%.jpg$",
			"%.sound$",
			"%.wav$",
			"%.mp3$",
			"%.ogg$",
			"Assets/",
			"%.blend$",
			"%.blend1$",
			"%.wave$",
			"%.enemy$",
			"%.tower$",
			"%.particle$",
			"%.quest$",
			"%.quest$",
			"%.fbx$",
			"%.vmdl$",
			"%.vmdl_c$",
			"%.vmat$",
			"%.vmat_c$",
			"%.quest_c$",
		},
	})
end, { desc = "file names" })
local builtin = require("telescope.builtin")
local actions = require("telescope.actions")

vim.keymap.set("n", "<leader>fg", function()
	builtin.live_grep({
		file_ignore_patterns = {
			"%.png$",
			"%.jpg$",
			"%.sound$",
			"%.wav$",
			"%.mp3$",
			"%.ogg$",
			"Assets/",
			"%.blend$",
			"%.blend1$",
			"%.fbx$",
			"%.vmdl$",
			"%.vmdl_c$",
			"%.vmat$",
			"%.vmat_c$",
			"%.tower$",
			"%.tower_c$",
			"%.quest$",
			"%.quest_c$",
			"%.enemy$",
			"%.enemy_c$",
			"%.particle$",
			"%.particle_c$",
			"%.wave_c$",
		},

		attach_mappings = function(_, map)
			map("i", "<C-f>", actions.to_fuzzy_refine)
			map("n", "<C-f>", actions.to_fuzzy_refine)

			return true
		end,
	})
end, { desc = "Fuzzy find file content" })
vim.keymap.set("n", "<leader>fu", builtin.buffers, { desc = "buffers" })
vim.keymap.set("n", "<leader>fh", builtin.help_tags, { desc = "help" })
vim.keymap.set("n", "<leader>fr", builtin.oldfiles, { desc = "recent buffers" })
vim.keymap.set("n", "<leader>fc", builtin.git_commits, { desc = "git commits" })
vim.keymap.set("n", "<leader>fb", builtin.git_branches, { desc = "git branches" })
vim.keymap.set("n", "<leader>fs", builtin.git_status, { desc = "git status" })
vim.keymap.set("n", "<leader>fd", builtin.command_history, { desc = "command history" })
vim.keymap.set("n", "<leader>fk", builtin.keymaps, { desc = "keymaps" })
vim.keymap.set("n", "<leader>fp", builtin.resume, { desc = "resume picker" })
vim.keymap.set("n", "<leader>f/", builtin.current_buffer_fuzzy_find, { desc = "search buffer" })
vim.keymap.set("n", "<leader>fl", builtin.resume, { desc = "Resume last Telescope search" })

--[[
vim.keymap.set("n", "<leader>fe", function()
	require("telescope.builtin").diagnostics({
		severity = vim.diagnostic.severity.ERROR,
	})
end, { desc = "workspace errors" })
]]
--
