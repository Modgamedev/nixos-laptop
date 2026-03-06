vim.api.nvim_create_autocmd("BufReadPost", {
  pattern = "*.md",
  callback = function(args)
    -- Абсолютный путь файла
    local path = vim.fn.fnamemodify(vim.fn.expand(args.file), ":p")

    -- Если не из Brain‑vault — ничего
    if not path:find("Brain%-vault") then
      return
    end

    -- Содержимое буфера
    local lines = vim.api.nvim_buf_get_lines(0, 0, -1, false)

    -- Только если пустой файл
    if #lines == 0 or (#lines == 1 and lines[1] == "") then
      -- Вставляем шаблон после загрузки буфера
      vim.schedule(function()
        if vim.api.nvim_buf_is_valid(0) then
          vim.api.nvim_buf_set_lines(0, 0, -1, false, {
            "ПРИВЕТ ТЕСТ",
            ""
          })
          -- Ставим курсор на строку 2
          vim.api.nvim_win_set_cursor(0, { 2, 0 })
        end
      end)
    end
  end,
})
