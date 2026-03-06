require("url-open").setup({
	highlight_url = {
		all_urls = {
			enabled = true, -- включить подсветку всех ссылок
			fg = "#21d5ff", -- цвет (можешь изменить на свой)
			underline = true, -- подчеркнуть ссылки
		},
		cursor_move = {
			enabled = true, -- подсветка под курсором при перемещении
			fg = "#199eff", -- цвет (можно свой)
			underline = true,
		},
	},
})

vim.o.mouse = "a" -- включаем мышь
vim.keymap.set("n", "<C-LeftMouse>", "<cmd>URLOpenUnderCursor<CR>", { noremap = true, silent = true })

