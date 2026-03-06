{ pkgs, ... }:

{
  stylix = {
    enable = true;                  # Включаем stylix
    autoEnable = true;              # автоматически включает тему для всех targets, которые он может распознать автоматически.
    polarity = "dark";              # Выбираем предпочитаемый режим
    base16Scheme = "${pkgs.base16-schemes}/share/themes/tokyo-night-dark.yaml";      #

    targets.mako = {
      enable = true;
    };
    targets.firefox = {
      enable = true;
      profileNames = [ "xymod" ];
    };
    targets.neovim = {  
      enable = true;  
      plugin = "base16-nvim"; # или "base16-nvim"  
    transparentBackground = {  
      main = true;          # прозрачность основного окна  
      signColumn = true;    # прозрачность колонки знаков  
      numberLine = true;    # прозрачность номеров строк  
    };  
  };  
  };
}
