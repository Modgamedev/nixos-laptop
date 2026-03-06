{ lib, config, pkgs, ... }:

let
  cfg = config.programs.cli.bat;
in
{
  # ============================================================
  # OPTIONS
  # ============================================================
  options.programs.cli.bat = {
    enable = lib.mkEnableOption "bat CLI tool with shell integration";

    stylix.enable = lib.mkEnableOption "Enable Stylix colors for bat";
  };

  # ============================================================
  # CONFIG
  # ============================================================
  config = lib.mkIf cfg.enable (lib.mkMerge [

    # ------------------------------------------------------------
    # Stylix → bat (ТОЛЬКО если Stylix реально включён)
    # ------------------------------------------------------------
    (lib.mkIf (cfg.stylix.enable && config.stylix.enable) {
      stylix.targets.bat.enable = true;
    })

    # ------------------------------------------------------------
    # bat
    # ------------------------------------------------------------
    {
      programs.bat = {
        enable = true;
        package = pkgs.bat;
        extraPackages = with pkgs.bat-extras; [
          batman
          batgrep
          batwatch
        ];
        config = {
          paging = "auto";
          pager  = "less --quit-if-one-screen --chop-long-lines";
          tabs   = "2";
          wrap   = "never";
          style  = "header,header-filesize,numbers,grid";
        };
      };

      # ------------------------------------------------------------
      # bash
      # ------------------------------------------------------------
      programs.bash = {
        shellAliases = {
          cat = "bat --paging=never";
          man = "batman";
        };
        initExtra = ''
          help() {
            "$@" --help 2>&1 | bat --language=help --style=plain
          }
        '';
      };

      # ------------------------------------------------------------
      # zsh
      # ------------------------------------------------------------
      programs.zsh = {
        shellAliases = {
          cat = "bat --paging=never";
          man = "batman";
        };
        shellGlobalAliases = {
          "--help" = "--help 2>&1 | bat --language=help --style=plain";
        };
      };

      # ------------------------------------------------------------
      # fish
      # ------------------------------------------------------------
      programs.fish = {
        shellAliases = {
          cat = "bat --paging=never";
          man = "batman";
        };
        preferAbbrs = true;
        shellAbbrs = {
          "--help" = "--help | bat --plain --language=help";
        };
      };
    }
  ]);
}
