/**
  # Emacs

  ## 🛠️ Tech Stack

  - [GNU Emacs homepage](https://www.gnu.org/software/emacs/).

  ## 📝 Documentation

  - [Emacs @ NixOS reference](https://search.nixos.org/packages?query=emacs).
*/
{
  config,
  lib,
  pkgs,
  ...
}:
let
  inherit (lib.meta) getExe;
  inherit (lib.modules) mkDefault mkIf;
  inherit (lib.options) mkEnableOption mkOption;
  inherit (lib.types) bool;

  cfg = config.biapy.programs.emacs;
in
{
  options.biapy.programs.emacs = {
    enable = mkEnableOption "emacs";

    defaultEditor = mkOption {
      type = bool;
      default = config.biapy.console.text-editors.default == "emacs";
      description = "Whether to set emacs as the default EDITOR.";
    };
  };

  config = mkIf cfg.enable {
    environment.defaultPackages = [ pkgs.emacs ];

    environment.variables.EDITOR = mkIf cfg.defaultEditor (mkDefault (baseNameOf (getExe pkgs.emacs)));
  };
}
