vim.api.nvim_create_autocmd("TextYankPost", {
	group = vim.api.nvim_create_augroup("highlight_yank", { clear = true }),
	pattern = "*",
	desc = "Highlight selection on yank",
	callback = function()
		vim.highlight.on_yank({ timeout = 200, visual = true })
	end,
})

vim.api.nvim_create_autocmd("FileType", {
	group = vim.api.nvim_create_augroup("RestNvimResizeGroup", { clear = true }),
	pattern = "rest_nvim_result",
	callback = function(args)
		-- The args table provides the ID of the buffer that triggered the event.
		local result_buf_id = args.buf

		vim.schedule(function()
			-- Iterate through all windows to find the one displaying the result buffer.
			for _, win_id in ipairs(vim.api.nvim_list_wins()) do
				local current_buf_id = vim.api.nvim_win_get_buf(win_id)

				-- If the window's buffer ID matches the rest_nvim_result buffer ID:
				if current_buf_id == result_buf_id then
					-- Save original window for context switch
					local original_win_id = vim.api.nvim_get_current_win()

					-- Temporarily focus the correct window to run the command on it
					vim.api.nvim_set_current_win(win_id)

					-- Resize the window
					vim.cmd("vertical resize 60")

					-- Restore focus to the window that was active before the resize logic
					if vim.api.nvim_win_is_valid(original_win_id) then
						vim.api.nvim_set_current_win(original_win_id)
					end

					-- Once resized, we can stop searching
					return
				end
			end
		end)
	end,
	desc = "Resize rest.nvim result window by inspecting active windows",
})
