{ config, pkgs, lib, ... }:
## На проверку
let
  oilLspDiagnostics = pkgs.vimUtils.buildVimPlugin {
    pname = "oil-lsp-diagnostics.nvim";
    version = "0.1.0";
    src = pkgs.fetchFromGitHub {
      owner = "JezerM";
      repo = "oil-lsp-diagnostics.nvim";
      rev = "master";
      sha256 = "oAoAQagOOwP4bJioGL8qC79oBWggldg2RivzTqgbYos=";
    };
    doCheck = false;
  };
in

{
  home.packages = with pkgs; [
      wl-clipboard
      ripgrep
      gcc
      nodejs
      tree-sitter
      tree-sitter-grammars.tree-sitter-nix
      ## Языковой сервер для LSP и форматтер
      lua-language-server    ## Lua - языковой сервер
      stylua                 ## Lua - форматтер
      nixd                   ## Nix - языковой сервер
      nixpkgs-fmt            ## Nix - форматтер
    ];  
  

    programs.neovim = {
    ##########################
    ### Основные настройки ###
    ##########################
    enable = true;                        ## Включаем neovim
    defaultEditor = true;                 ## Редактор по умолчанию
    viAlias = true;
    vimAlias = true;
    vimdiffAlias = true;
    extraPackages = [
      pkgs.tree-sitter-grammars.tree-sitter-nix
    ];


    ##########################
    ### Установка плагинов ###
    ##########################
    plugins = with pkgs.vimPlugins; [
      url-open
      lualine-nvim                        ## Строка статуса внизу
      nvim-web-devicons
      indent-blankline-nvim               ## Вертикальные линии отступов (структура кода)
      oil-nvim                            ## Файловый менеджер (буфферный)
      oil-git-nvim                        ## Ототбражение git статуса в oil 
      oilLspDiagnostics                   ## Ототбражение lsp инфо в oil (справа от файла)
      noice-nvim                          ## Командная строка + уведомления
      nvim-notify
      langmapper-nvim
      nvim-scrollbar
      gitsigns-nvim
      nvim-colorizer-lua
      nvim-hlslens
      nvim-autopairs                      ## Автозакрытие кавычек/скобок 
      smear-cursor-nvim                   ## Анимация курсора
      modicator-nvim                      ## Цвет номера текущей строки от режима
      blink-cmp
      ##(nvim-treesitter.withPlugins (plugins: [
      ##plugins.bash
      ##plugins.lua
      ##  plugins.nix
      ##  plugins.json
      ##  plugins.css
      ##  plugins.html
      ##  plugins.javascript
      ##  plugins.regex
      ##]))
    ];

    #######################
    ###   LUA конфиги   ###
    #######################
    extraLuaConfig = ''
      -- Плагины
      ${builtins.readFile ./plugins/plugins_settings.lua}      -- Настройки плагинов (TODO переделываю каждый в отдельный файл)
      ${builtins.readFile ./plugins/oil.lua}                   -- Файловый менеджер буфферный
      ${builtins.readFile ./plugins/noice.lua}                 -- Командная строка и уведомления
      ${builtins.readFile ./plugins/lualine.lua}               -- Строка статуса снизу и вкладки сверху
      ${builtins.readFile ./plugins/blink-cmp.lua}             -- Автодополнение
      ${builtins.readFile ./plugins/url-open.lua}              -- Подсветка и открытие ссылок
      -- Настройки NeoVim дефолтные
      ${builtins.readFile ./settings/default_bindings.lua}     -- Настройки биндингов основные
      ${builtins.readFile ./settings/default_settings.lua}     -- Основные настройки
      ${builtins.readFile ./settings/default_terminal.lua}     -- Настройки встроенного терминала
      ${builtins.readFile ./settings/default_lsp.lua}          -- LSP сервер
      ${builtins.readFile ./settings/default_treesitter.lua}   -- Триситтер
    '';
  };
}
