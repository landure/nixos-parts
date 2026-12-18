/**
  # micro editor

  ## 🛠️ Tech Stack

  - [micro homepage](https://micro-editor.github.io/)
    ([micro @ GitHub](https://github.com/zyedidia/micro)).

  ## 📝 Documentation

  - [micro @ NixOS reference](https://search.nixos.org/packages?query=micro).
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

  cfg = config.biapy.programs.micro;
in
{
  options.biapy.programs.micro = {
    enable = mkEnableOption "micro editor";

    defaultEditor = mkOption {
      type = bool;
      default = config.biapy.console.text-editors.default == "micro";
      description = "Whether to set micro as the default EDITOR.";
    };
  };

  config = mkIf cfg.enable {
    environment.defaultPackages = [ pkgs.micro ];

    environment.variables.EDITOR = mkIf cfg.defaultEditor (mkDefault (baseNameOf (getExe pkgs.micro)));
  };
}
