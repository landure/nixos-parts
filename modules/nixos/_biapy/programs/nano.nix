/**
  # nano editor

  ## 🛠️ Tech Stack

  - [GNU nano homepage](https://www.nano-editor.org/).

  ## 📝 Documentation

  - [programs.nano @ NixOS reference](https://search.nixos.org/options?query=programs.nano).
*/
{
  config,
  lib,
  ...
}:
let
  inherit (lib.modules) mkDefault mkIf;
  inherit (lib.options) mkEnableOption mkOption;
  inherit (lib.types) bool;

  cfg = config.biapy.programs.nano;
in
{
  options.biapy.programs.nano = {
    enable = mkEnableOption "nano";

    defaultEditor = mkOption {
      type = bool;
      default = config.biapy.console.text-editors.default == "nano";
      description = "Whether to set nano as the default EDITOR.";
    };
  };

  config = mkIf cfg.enable {
    programs.nano = {
      enable = mkDefault true;
      defaultEditor = mkDefault cfg.defaultEditor;

      nanorc = mkDefault ''
        set nowrap
        set tabstospaces
        set tabsize 2
      '';

      syntaxHighlight = mkDefault true;
    };
  };
}
