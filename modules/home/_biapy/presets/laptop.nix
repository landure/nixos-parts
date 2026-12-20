/**
  # desktop laptop preset
*/
{ config, lib, ... }:
let
  inherit (lib.options) mkEnableOption;
  inherit (lib.modules) mkDefault mkIf;

  cfg = config.biapy.presets.laptop;
in
{
  options.biapy.presets.laptop.enable = mkEnableOption "laptop preset";

  config = mkIf cfg.enable {
    biapy = {
      presets.console.enable = mkDefault true;

      desktop = {
        common.enable = mkDefault true;
        dev.enable = mkDefault true;
        media.enable = mkDefault true;
        network.enable = mkDefault true;
        web.enable = mkDefault true;
      };

      wayland.windowManager.sway.enable = mkDefault true;
    };
  };
}
