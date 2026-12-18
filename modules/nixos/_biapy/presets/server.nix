/**
  # Server preset
*/
{ config, lib, ... }:
let
  inherit (lib.options) mkEnableOption;
  inherit (lib.modules) mkIf mkDefault;

  cfg = config.biapy.presets.server;
in
{
  options.biapy.presets.server.enable = mkEnableOption "Server presets";

  config = mkIf cfg.enable {
    biapy = {
      services.openssh.enable = mkDefault true;
      system = {
        nix-sane-defaults.enable = mkDefault true;
        no-sleep.enable = mkDefault true;
      };

      console = {
        keyMap.ergol.enable = mkDefault true;
        # sudo.enable = mkDefault true;
        modern-cli.enable = mkDefault true;
      };

    };
  };
}
