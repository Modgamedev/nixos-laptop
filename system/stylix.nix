
{ pkgs, ... }:

{
  stylix = {
    enable = true;                                                                    # Включаем stylix
    autoEnable = true;                                                                # автоматически включает тему для всех targets, которые он может распознать автоматически.
    base16Scheme = "${pkgs.base16-schemes}/share/themes/tokyo-night-dark.yaml";       #
    polarity = "dark";                                                                # Выбираем предпочитаемый режим
  };
}
