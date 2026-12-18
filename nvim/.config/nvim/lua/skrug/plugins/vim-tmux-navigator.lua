-- Outside tmux but inside herdr, move to the herdr pane at the window edge
-- (counterpart of ~/tools/herdr-navigate).
local function navigate(dir)
	if vim.env.TMUX or not vim.env.HERDR_PANE_ID then
		vim.cmd("TmuxNavigate" .. dir:sub(1, 1):upper() .. dir:sub(2))
		return
	end
	local win = vim.api.nvim_get_current_win()
	vim.cmd("wincmd " .. ({ left = "h", down = "j", up = "k", right = "l" })[dir])
	if win == vim.api.nvim_get_current_win() then
		vim.system({ "herdr", "pane", "focus", "--direction", dir, "--pane", vim.env.HERDR_PANE_ID })
	end
end

return {
	"christoomey/vim-tmux-navigator",
	cmd = {
		"TmuxNavigateLeft",
		"TmuxNavigateDown",
		"TmuxNavigateUp",
		"TmuxNavigateRight",
		"TmuxNavigatePrevious",
	},
	keys = {
		{ "<S-Left>", function() navigate("left") end },
		{ "<S-Down>", function() navigate("down") end },
		{ "<S-Up>", function() navigate("up") end },
		{ "<S-Right>", function() navigate("right") end },
	},
}
