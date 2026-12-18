/**
  # X server (wayland)

  ## 📝 Documentation

  - [environment.sessionVariables @ NixOS reference](https://search.nixos.org/options?query=environment.sessionVariables).
  - [fonts.fontconfig @ NixOS reference](https://search.nixos.org/options?query=fonts.fontconfig.).
  - [services.libinput @ NixOS reference](https://search.nixos.org/options?query=services.libinput.).
  - [services.xserver @ NixOS reference](https://search.nixos.org/options?query=services.xserver.).
*/
{
  config,
  lib,
  ...
}:
let
  inherit (lib.options) mkEnableOption;
  inherit (lib.modules) mkIf mkDefault;

  cfg = config.biapy.services.xserver;
in
{
  options.biapy.services.xserver.enable = mkEnableOption "X server defaults";

  config = mkIf cfg.enable {
    # Optional, hint electron apps to use wayland:
    environment = {
      sessionVariables.NIXOS_OZONE_WL = mkDefault "1";
      # defaultPackages = with pkgs; [ ghostty ];
    };

    fonts.fontconfig.enable = mkDefault true;

    services = {
      libinput.enable = mkDefault true; # touchpad support
      xserver = {
        enable = mkDefault true;
        # resolutions = [{ x = 1920; y = 1080; }];
        # virtualScreen = { x = 1920; y = 1080; };

        autorun = mkDefault true; # run on graphic interface startup
      };
    };
  };
}
