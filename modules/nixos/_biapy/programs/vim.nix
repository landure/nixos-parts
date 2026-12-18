/**
  # Vim

  ## 🛠️ Tech Stack

  - [Vim homepage](https://www.vim.org/).

  ## 📝 Documentation

  - [programs.vim @ NixOS reference](https://search.nixos.org/options?query=programs.vim).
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

  cfg = config.biapy.programs.vim;
in
{
  options.biapy.programs.vim = {
    enable = mkEnableOption "vim";

    defaultEditor = mkOption {
      type = bool;
      default = config.biapy.console.text-editors.default == "vim";
      description = "Whether to set vim as the default EDITOR.";
    };
  };

  config = mkIf cfg.enable {
    programs.vim = {
      enable = mkDefault true;
      defaultEditor = mkDefault cfg.defaultEditor;
    };
  };
}
