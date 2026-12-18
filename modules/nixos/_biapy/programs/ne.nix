/**
  # ne editor

  ## 🛠️ Tech Stack

  - [ne @ GitHub](https://github.com/vigna/ne/).

  ## 📝 Documentation

  - [ne @ NixOS reference](https://search.nixos.org/packages?query=ne).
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

  cfg = config.biapy.programs.ne;
in
{
  options.biapy.programs.ne = {
    enable = mkEnableOption "ne editor";

    defaultEditor = mkOption {
      type = bool;
      default = config.biapy.console.text-editors.default == "ne";
      description = "Whether to set ne as the default EDITOR.";
    };
  };

  config = mkIf cfg.enable {
    environment.defaultPackages = [ pkgs.ne ];

    environment.variables.EDITOR = mkIf cfg.defaultEditor (mkDefault (baseNameOf (getExe pkgs.ne)));
  };
}
