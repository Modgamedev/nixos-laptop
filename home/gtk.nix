{ pkgs, ... }:

{
  home.packages = with pkgs; [ dconf ];

  gtk = {
    enable = true;
    theme = {
      name    = "Tokyonight-Dark";
      package = pkgs.tokyonight-gtk-theme;
    };
    iconTheme = {
      name    = "Flat-Remix-Black-Dark";
      package = pkgs.flat-remix-icon-theme;
    };
  };
}
