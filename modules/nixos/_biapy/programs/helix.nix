/**
  # Helix editor

  ## 🛠️ Tech Stack

  - [Helix homepage](https://helix-editor.com/)
    ([Helix @ GitHub](https://github.com/helix-editor/helix)).

  ## 📝 Documentation

  - [Helix @ NixOS reference](https://search.nixos.org/packages?query=helix).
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

  cfg = config.biapy.programs.helix;
in
{
  options.biapy.programs.helix = {
    enable = mkEnableOption "helix";

    defaultEditor = mkOption {
      type = bool;
      default = config.biapy.console.text-editors.default == "helix";
      description = "Whether to set helix as the default EDITOR.";
    };
  };

  config = mkIf cfg.enable {
    environment.defaultPackages = [ pkgs.helix ];

    environment.variables.EDITOR = mkIf cfg.defaultEditor (mkDefault (baseNameOf (getExe pkgs.helix)));
  };
}
