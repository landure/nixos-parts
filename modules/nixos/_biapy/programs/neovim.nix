/**
  # Neovim

  ## 🛠️ Tech Stack

  - [Neovim homepage](https://neovim.io/)
    ([Neovim @ GitHub](https://github.com/neovim/neovim)).

  ## 📝 Documentation

  - [programs.neovim @ NixOS reference](https://search.nixos.org/options?query=programs.neovim).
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

  cfg = config.biapy.programs.neovim;
in
{
  options.biapy.programs.neovim = {
    enable = mkEnableOption "neovim";

    defaultEditor = mkOption {
      type = bool;
      default = config.biapy.console.text-editors.default == "neovim";
      description = "Whether to set neovim as the default EDITOR.";
    };
  };

  config = mkIf cfg.enable {
    programs.neovim = {
      enable = mkDefault true;
      defaultEditor = mkDefault cfg.defaultEditor;
      viAlias = mkDefault (!config.programs.vim.enable);
      vimAlias = mkDefault (!config.programs.vim.enable);
    };
  };
}
