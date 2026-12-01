return {
	"mfussenegger/nvim-dap",
	dependencies = {
		"rcarriga/nvim-dap-ui",
		"theHamsta/nvim-dap-virtual-text",
		"nvim-neotest/nvim-nio",
	},
	config = function()
		local dap = require("dap")
		local dapui = require("dapui")
		dapui.setup({
			layouts = {
				{
					elements = {
						{ id = "scopes", size = 0.8 }, -- Variables
						{ id = "stacks", size = 0.2 }, -- Call Stack
					},
					size = 40,
					position = "right",
				},
				{
					elements = {
						{ id = "console", size = 1.0 }, -- Programm Output
					},
					size = 10,
					position = "bottom",
				},
			},
		})
		vim.fn.sign_define("DapBreakpoint", {
			text = "🔴",
			texthl = "DapBreakpoint",
		})

		vim.fn.sign_define("DapBreakpointCondition", {
			text = "🟡",
			texthl = "DapBreakpointCondition",
		})

		vim.fn.sign_define("DapLogPoint", {
			text = "🔵",
			texthl = "DapLogPoint",
		})

		vim.fn.sign_define("DapStopped", {
			text = "▶",
			texthl = "DapStopped",
			linehl = "DapStoppedLine",
		})
		vim.api.nvim_set_hl(0, "DapStopped", {
			fg = "#50fa7b",
			bold = true,
		})

		vim.api.nvim_set_hl(0, "DapStoppedLine", {
			bg = "#2d3f2d",
		})
		vim.keymap.set("n", "<leader>dp", function()
			dap.terminate()
			dap.clear_breakpoints()
		end, { desc = "Terminate and clear bp" })

		vim.keymap.set("n", "<leader>dc", dap.continue, { desc = "Continue" })
		vim.keymap.set("n", "<leader>do", dap.step_over, { desc = "Step over" })
		vim.keymap.set("n", "<leader>di", dap.step_into, { desc = "Step into" })
		vim.keymap.set("n", "<leader>du", dap.step_out, { desc = "Step out" })
		vim.keymap.set("n", "<leader>db", dap.toggle_breakpoint, { desc = "Breakpoint" })
		vim.keymap.set("n", "<leader>dt", dap.run_to_cursor, { desc = "Run to cursor" })
		vim.keymap.set("n", "<leader>dr", dap.repl.toggle, { desc = "REPL" })
		vim.keymap.set("n", "<leader>dj", dap.down, { desc = "Stack down" })
		vim.keymap.set("n", "<leader>dk", dap.up, { desc = "Stack up" })
		vim.keymap.set("n", "<leader>dq", dap.terminate, { desc = "Terminate" })
		vim.keymap.set("n", "<leader>dg", dapui.toggle, { desc = "Toggle DAP UI" })
		vim.keymap.set("n", "<leader>dx", dap.clear_breakpoints, { desc = "Clear all breakpoints" })

		local function set_debug_keys()
			vim.keymap.set("n", "o", dap.step_over, { desc = "Step over" })
			vim.keymap.set("n", "i", dap.step_into, { desc = "Step into" })
			vim.keymap.set("n", "u", dap.step_out, { desc = "Step out" })
			vim.keymap.set("n", "c", dap.continue, { desc = "Continue" })

			vim.notify("Debug mode active")
		end

		local function remove_debug_keys()
			pcall(vim.keymap.del, "n", "o")
			pcall(vim.keymap.del, "n", "i")
			pcall(vim.keymap.del, "n", "u")
			pcall(vim.keymap.del, "n", "c")

			vim.notify("Debug mode ended")
		end

		dap.listeners.after.event_initialized["debug_keys"] = set_debug_keys

		dap.listeners.before.event_terminated["debug_keys"] = remove_debug_keys
		dap.listeners.before.event_exited["debug_keys"] = remove_debug_keys
		dap.listeners.after.event_initialized["dapui_config"] = function()
			dapui.open()
		end

		dap.listeners.before.event_terminated["dapui_config"] = function()
			dapui.close()
		end

		dap.listeners.before.event_exited["dapui_config"] = function()
			dapui.close()
		end
	end,
}
