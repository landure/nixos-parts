/**
  # Laptop preset
*/
{ config, lib, ... }:
let
  inherit (lib.options) mkEnableOption;
  inherit (lib.modules) mkIf mkDefault;

  cfg = config.biapy.presets.laptop;
in
{
  options.biapy.presets.laptop.enable = mkEnableOption "Laptop preset";

  config = mkIf cfg.enable {
    biapy = {
      presets = {
        console.enable = mkDefault true;
        workstation.enable = mkDefault true;
      };
      programs.sway.enable = mkDefault true;
      system = {
        # boot.enable = mkDefault true;
        cache.enable = mkDefault true;
        #usb-storage.enable = mkDefault true;
        # zswap.enable = mkDefault true;
      };
    };
  };
}
