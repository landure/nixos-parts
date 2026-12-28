/**
  # desktop preset
*/
{ config, lib, ... }:
let
  inherit (lib.options) mkEnableOption;
  inherit (lib.modules) mkDefault mkIf;

  cfg = config.biapy.presets.desktop;
in
{
  options.biapy.presets.desktop.enable = mkEnableOption "desktop preset";

  config = mkIf cfg.enable {
    biapy = {
      presets.console.enable = mkDefault true;

      desktop = {
        common.enable = mkDefault true;
        design.enable = mkDefault true;
        email.enable = mkDefault true;
        graphics.enable = mkDefault true;
        media.enable = mkDefault true;
        network.enable = mkDefault true;
        web.enable = mkDefault true;
      };

      wayland.windowManager.sway.enable = mkDefault true;
    };
  };
}
