--                Настройки: Встрооенный LSP                       --
--                      Языковой сервер                            --
---------------------------------------------------------------------

--###################################################################
--############    Секция A: Настройки языков серверов    ############
--###################################################################

--(A1)-- Общие настройки всех серверов ------------------------------
vim.lsp.config("*", {
	capabilities = require("blink.cmp").get_lsp_capabilities(), -- Какой движок автодополнения будет использоваться для LSP‑подсказок
	root_markers = { ".git" }, -- (Fallback) Как LSP должен определять корень проекта
})
--(A2)-- Lua --------------------------------------------------------
vim.lsp.config("lua_ls", {
	cmd = { "lua-language-server" }, -- Команда для запуска LSP‑сервера Lua
	filetypes = { "lua" }, -- Типы файлов
	root_markers = { ".luarc.json", ".luarc.jsonc", ".git" }, -- Как LSP должен определять корень проекта
	settings = {
		Lua = {
			diagnostics = { globals = { "vim" } },
			format = { enable = true },
			runtime = { version = "LuaJIT" },
			workspace = {
				checkThirdParty = false,
				library = {
					vim.env.VIMRUNTIME,
					vim.fn.stdpath("config"),
				},
			},
		},
	},
})
--(A3)-- Nix --------------------------------------------------------
vim.lsp.config("nixd", {
	cmd = { "nixd" }, -- запускаем nixd
	filetypes = { "nix" }, -- обрабатываем Nix-файлы
	root_markers = { "flake.nix", ".git" }, --
	settings = {}, -- можно расширить, если нужно
})

--###################################################################
--############   Секция B: Включение языковых серверов   ############
--###################################################################

vim.lsp.enable({ "lua_ls", "nixd" })

-- Форматирование Lua через Stylua
local function fmt_lua()
	local buf = vim.api.nvim_get_current_buf()
	local txt = table.concat(vim.api.nvim_buf_get_lines(buf, 0, -1, false), "\n")
	local job = vim.fn.jobstart({ "stylua", "-" }, {
		stdout_buffered = true,
		stderr_buffered = true,
		on_stdout = function(_, d)
			if d then
				vim.schedule(function()
					vim.api.nvim_buf_set_lines(buf, 0, -1, false, d)
				end)
			end
		end,
		on_stderr = function(_, e)
			if e and #e > 0 then
				vim.schedule(function()
					vim.notify(table.concat(e, "\n"), vim.log.levels.ERROR)
				end)
			end
		end,
	})
	vim.fn.chansend(job, txt)
	vim.fn.chanclose(job, "stdin")
end

vim.api.nvim_create_user_command("FormatLua", fmt_lua, {})
vim.api.nvim_create_autocmd("BufWritePre", { pattern = "*.lua", callback = fmt_lua })

