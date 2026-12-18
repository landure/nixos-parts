/**
  # Modern CLI tools

  ## 🛠️ Tech Stack

  - [dog-community homepage](https://dog.ramfield.net/)
    ([dog-community @ GitHub](https://github.com/Dj-Codeman/dog_community)).
  - [doggo homepage](https://doggo.mrkaran.dev/)
    ([doggo @ GitHub](https://github.com/mr-karan/doggo)).
  - [dust @ GitHub](https://github.com/bootandy/dust).
*/
{
  config,
  lib,
  pkgs,
  ...
}:
let
  inherit (lib.options) mkEnableOption;
  inherit (lib.modules) mkIf mkDefault;

  cfg = config.biapy.console.modern-cli;

in
{
  options.biapy.console.modern-cli.enable = mkEnableOption "Modern CLI tools";

  config = mkIf cfg.enable {
    environment.defaultPackages = with pkgs; [
      fd
      jq
      ripgrep
      yq-go
      zellij
    ];

    biapy = {
      console = {
        files.enable = mkDefault true;
        monitoring.enable = mkDefault true;
        network.enable = mkDefault true;
        systemd.enable = mkDefault true;
        text-editors.enable = mkDefault true;
      };

      programs = {
        bash.enable = mkDefault true;
        bat.enable = mkDefault true;
        eza.enable = mkDefault true;
        fzf.enable = mkDefault true;
        git.enable = mkDefault true;
        starship.enable = mkDefault true;
        zsh.enable = mkDefault true;
      };
    };

    programs.zoxide.enable = mkDefault true;
  };
}
