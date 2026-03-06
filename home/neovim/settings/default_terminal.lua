---------------------------------------------------------------------
--                   Встроенный терминал Neovim                    --
---------------------------------------------------------------------

--###################################################################
--############         Секция A: Основная логика         ############
--###################################################################
_G.float_term_bufnr = nil    -- Переменная
--(A1)-- Функция плавающего терминала -------------------------------
function _G.toggle_floating_term()
  -- (A1.1) Если буфер существует и открыт в окне — закрываем окно ---
  if float_term_bufnr and vim.api.nvim_buf_is_valid(float_term_bufnr) then
    for _, win in ipairs(vim.api.nvim_list_wins()) do
      if vim.api.nvim_win_get_buf(win) == float_term_bufnr then
        vim.api.nvim_win_close(win, true)
        return
      end
    end
  end
  -- (A1.2) Если буфера нет — создаём новый -------------------------
  if not float_term_bufnr or not vim.api.nvim_buf_is_valid(float_term_bufnr) then
    float_term_bufnr = vim.api.nvim_create_buf(false, true)
  end
  -- (A1.3) Размеры и позиция floating-окна -------------------------
  local width  = math.floor(vim.o.columns * 0.8)
  local height = math.floor(vim.o.lines   * 0.8)
  local row    = math.floor((vim.o.lines  - height) / 2)
  local col    = math.floor((vim.o.columns - width)  / 2)

  local win_opts = {
    relative = "editor",
    width    = width,
    height   = height,
    row      = row,
    col      = col,
    border   = "rounded",
  }
  -- (A1.4) Открываем floating-окно --------------------------------
  vim.api.nvim_open_win(float_term_bufnr, true, win_opts)
  -- (A1.5) Запуск shell, если терминал ещё не создан ---------------
  local ok = pcall(vim.api.nvim_buf_get_var, float_term_bufnr, "terminal_job_id")
  if not ok then
    vim.fn.termopen(vim.o.shell)
  end
  -- (A1.6) Переход в insert-mode ----------------------------------
  vim.cmd("startinsert")
  -- (A1.7) Локальные биндинги терминала ----------------------------
  local key_opts = { silent = true, buffer = float_term_bufnr }
  -- ESC — закрыть floating terminal
  vim.keymap.set("t", "<Esc>", [[<C-\><C-n>:close<CR>]], key_opts)
  -- Leader + t — toggle (закрыть)
  vim.keymap.set("t", "<leader>t", [[<C-\><C-n>:close<CR>]], key_opts)
end

--###################################################################
--############        Секция C: Глобальные биндинги      ############
--###################################################################
vim.keymap.set( "n", "<leader>t", toggle_floating_term )    -- Открыть  плавающий терминал
vim.keymap.set( "n", "<leader>е", toggle_floating_term )    -- Открыть плавающий терминал ()Для русской раскладки)
