/**
  # Desktop preset
*/
{ config, lib, ... }:
let
  inherit (lib.options) mkEnableOption;
  inherit (lib.modules) mkIf mkDefault;

  cfg = config.biapy.presets.desktop;
in
{
  options.biapy.presets.desktop.enable = mkEnableOption "Desktop presets";

  config = mkIf cfg.enable {
    biapy = {
      presets = {
        console.enable = mkDefault true;
        workstation.enable = mkDefault true;
      };
      programs.sway.enable = mkDefault true;
    };

    # Add Udev rules for ZSA keyboards
    hardware.keyboard.zsa.enable = mkDefault true;
  };
}
