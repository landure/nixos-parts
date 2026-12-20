/**
  # eza

  eza is a modern alternative to ls.

  ## 🛠️ Tech Stack

  - [eza homepage](https://eza.rocks/)
    ([eza @ GitHub](https://github.com/eza-community/eza)).

  ## 📝 Documentation

  - [eza @ NixOS reference](https://search.nixos.org/packages?query=eza).

  ## 🙇 Acknowledgements

  - [programs.eza @ Home Manager](https://github.com/nix-community/home-manager/blob/master/modules/programs/eza.nix).
*/
{
  config,
  lib,
  pkgs,
  ...
}:
let
  inherit (lib.lists) optional optionals;
  inherit (lib.modules) mkDefault mkIf;
  inherit (lib.options) mkEnableOption mkOption mkPackageOption;
  inherit (lib.strings) escapeShellArgs;
  inherit (lib.types)
    bool
    enum
    listOf
    nullOr
    str
    ;

  cfg = config.biapy.programs.eza;
in
{
  options.biapy.programs.eza = {
    enable = mkEnableOption "eza, a modern replacement for ls";

    package = mkPackageOption pkgs "eza" { };

    extraOptions = mkOption {
      type = listOf str;
      default = [
        "--group-directories-first"
        "--header"
      ];
      example = [
        "--group-directories-first"
        "--header"
      ];
      description = "Extra command line options passed to eza.";
    };

    icons = mkOption {
      type = nullOr (enum [
        "auto"
        "always"
        "never"
      ]);
      default = "auto";
      description = "Display icons next to file names (--icons).";
    };

    colors = mkOption {
      type = nullOr (enum [
        "auto"
        "always"
        "never"
      ]);
      default = "auto";
      description = "Use terminal colors in output (--color).";
    };

    git = mkOption {
      type = bool;
      default = false;
      description = "List each file's Git status if tracked or ignored (--git).";
    };
  };

  config = mkIf cfg.enable {
    environment = {
      defaultPackages = [ cfg.package ];

      shellAliases =
        let
          args = escapeShellArgs (
            optionals (cfg.icons != null) [
              "--icons"
              cfg.icons
            ]
            ++ optionals (cfg.colors != null) [
              "--color"
              cfg.colors
            ]
            ++ optional cfg.git "--git"
            ++ cfg.extraOptions
          );
        in
        {
          eza = mkDefault (if args == "" then "eza" else "eza ${args}");
          ls = "eza";
          # Set by environment.shell.enable
          # l = "eza -alh";
          # ll = "eza -l";
          la = mkDefault "eza -a";
          lt = mkDefault "eza --tree";
          lla = mkDefault "eza -la";
          ltd = mkDefault "eza --tree --only-dirs --level=2 --ignore-glob='cache|log|logs|node_modules|vendor'";
          lt3d = mkDefault "eza --tree --only-dirs --level=3 --ignore-glob='cache|log|logs|node_modules|vendor'";
          lt4d = mkDefault "eza --tree --only-dirs --level=4 --ignore-glob='cache|log|logs|node_modules|vendor'";
          lt5d = mkDefault "eza --tree --only-dirs --level=5 --ignore-glob='cache|log|logs|node_modules|vendor'";
        };
    };
  };
}
