vim.pack.add({
	{ src = "https://github.com/sindrets/diffview.nvim" },
	{ src = "https://github.com/smnatale/remark.nvim" },
})

local actions = require("diffview.actions")
require("diffview").setup({
	use_icons = false,
	keymaps = {
		view = {
			{ "n", "<leader>co", "<cmd>RemarkComment<cr>", { desc = "Comment on source line" } },
			{ "n", "<leader>cc", vim.lsp.document_color.color_presentation, { desc = "Colour value convert" } },
			{ "n", "<leader>c0", actions.conflict_choose("ours"), { desc = "Choose OURS conflict version" } },
		},
	},
	view = { default = { layout = "diff2_horizontal" } },
	file_panel = { listing_style = "tree", win_config = { position = "left", width = 35 } },
	hooks = {
		view_opened = function(view)
			view.panel:focus()
		end,
	},
})
require("remark").setup({ snippets = true })

local function open_review(base)
	if not base or base == "" then
		local command = { vim.fn.expand("~/.dotfiles/shell-scripts/.local/bin/nvim-review"), "--resolve", "--cwd", vim.fn.getcwd() }
		local result = vim.system(command, { text = true }):wait()
		if result.code ~= 0 then
			vim.notify(result.stderr, vim.log.levels.ERROR)
			return
		end
		local info = vim.json.decode(result.stdout)
		base = info.merge_base
		vim.notify("Review base: " .. info.base .. " (" .. info.reason .. "), merge-base " .. base:sub(1, 12))
	else
		local result = vim.system({ "git", "merge-base", base, "HEAD" }, { text = true }):wait()
		if result.code ~= 0 then
			vim.notify(result.stderr, vim.log.levels.ERROR)
			return
		end
		base = vim.trim(result.stdout)
	end
	-- A single revision compares that ancestor to the actual working tree.
	vim.cmd("DiffviewOpen " .. base)
end


vim.api.nvim_create_user_command("Review", function(opts)
	open_review(opts.args)
end, { nargs = "?", desc = "Review against merge-base with optional explicit base" })
vim.keymap.set("n", "<leader>rd", "<cmd>DiffviewOpen<cr>", { desc = "Diffview uncommitted changes" })
vim.keymap.set("n", "<leader>rD", "<cmd>Review<cr>", { desc = "Diffview branch review, automatic base" })
vim.keymap.set("n", "<leader>rq", "<cmd>DiffviewClose<cr>", { desc = "Close Diffview" })
vim.keymap.set("n", "<leader>co", "<cmd>RemarkComment<cr>", { desc = "Comment on source line" })
-- Use a colon mapping so Neovim supplies the visual range to the command.
vim.keymap.set("x", "<leader>co", ":RemarkComment<cr>", { desc = "Comment on selected source lines" })
vim.keymap.set("n", "<leader>ha", "<cmd>RemarkDone<cr>", { desc = "Copy review comments for Orca" })
