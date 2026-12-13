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

local function run(command, timeout)
	local ok, result = pcall(function()
		return vim.system(command, { text = true, timeout = timeout or 10000 }):wait()
	end)
	return ok and result.code == 0 and vim.trim(result.stdout) or ""
end

local function resolve_base()
	local function git(...)
		return run(vim.list_extend({ "git" }, { ... }))
	end
	local function exists(ref)
		return ref and ref ~= "" and git("rev-parse", "--verify", "--end-of-options", ref .. "^{commit}") ~= ""
	end
	local root = git("rev-parse", "--show-toplevel")
	if root == "" then return nil, "Choose an existing Git worktree." end
	local branch = git("symbolic-ref", "--short", "HEAD")
	if branch == "" then branch = git("rev-parse", "--short", "HEAD") end
	local base, reason = vim.env.NVIM_REVIEW_BASE, "explicit override"
	if not base or base == "" then
		local output = run({ "gh", "pr", "list", "--state", "open", "--head", branch, "--json", "baseRefName", "--limit", "2" }, 5000)
		local ok, prs = pcall(vim.json.decode, output)
		local targets = {}
		if ok and type(prs) == "table" then
			for _, pr in ipairs(prs) do if pr.baseRefName then targets[pr.baseRefName] = true end end
		end
		local names = vim.tbl_keys(targets)
		if #names == 1 then
			for _, ref in ipairs({ "origin/" .. names[1], names[1] }) do
				if exists(ref) then base, reason = ref, "open PR target"; break end
			end
		end
	end
	if not base or base == "" then
		local configured = git("config", "--get", "review.base")
		local common = git("rev-parse", "--path-format=absolute", "--git-common-dir")
		local project = vim.fn.fnamemodify(common, ":t") == ".git" and vim.fn.fnamemodify(common, ":h:t") or vim.fn.fnamemodify(root, ":t")
		local remote = git("remote", "get-url", "origin"):gsub("/$", ""):match("([^/]+)$") or ""
		remote = remote:gsub("%.git$", ""):lower()
		project = project:lower()
		local known = (project == "vvstudios" or remote == "vvstudios") and "origin/dev" or (project == "horus" or remote == "horus") and "origin/production" or nil
		local candidate = configured ~= "" and configured or known
		if exists(candidate) then base, reason = candidate, configured ~= "" and "project review.base" or "known project base"
		elseif configured ~= "" then return nil, "Configured review.base is unavailable locally: " .. configured end
	end
	if not base or base == "" then
		local candidate = git("symbolic-ref", "--short", "refs/remotes/origin/HEAD")
		if candidate == "" then
			local output = run({ "git", "ls-remote", "--symref", "origin", "HEAD" }, 5000)
			local target = output:match("ref: refs/heads/([^\t\n]+)\tHEAD")
			candidate = target and "origin/" .. target or ""
		end
		if exists(candidate) then base, reason = candidate, "remote default branch" end
	end
	if not base or base == "" then return nil, "No review base found locally. Pass a base to :Review or set git config review.base." end
	if not exists(base) then return nil, "Review base is unavailable locally: " .. base end
	return base, reason
end

local function open_review(base)
	local reason
	if not base or base == "" then
		base, reason = resolve_base()
		if not base then vim.notify(reason, vim.log.levels.ERROR); return end
	end
	local result = vim.system({ "git", "merge-base", base, "HEAD" }, { text = true }):wait()
	if result.code ~= 0 then vim.notify(result.stderr, vim.log.levels.ERROR); return end
	local merge_base = vim.trim(result.stdout)
	if reason then vim.notify("Review base: " .. base .. " (" .. reason .. "), merge-base " .. merge_base:sub(1, 12)) end
	vim.cmd("DiffviewOpen " .. merge_base)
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
