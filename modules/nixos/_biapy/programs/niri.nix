/**
  # Niri compositor

  ## 🛠️ Tech Stack

  - [Niri homepage](https://niri-wm.github.io/niri/)
    ([Niri @ GitHub](https://github.com/niri-wm/niri)).
  - [IIO-Niri @ GitHub](https://github.com/Zhaith-Izaliel/iio-niri)
    listen to iio-sensor-proxy and updates Niri output orientation
    depending on the accelerometer orientation.

  ## 📝 Documentation

  - [programs.niri @ NixOS reference](https://search.nixos.org/options?query=programs.niri.).
  - [programs.waybar @ NixOS reference](https://search.nixos.org/options?query=programs.waybar.).
  - [services.iio-niri @ NixOS reference](https://search.nixos.org/options?query=services.iio-niri.).
  - [services.gnome.gnome-keyring @ NixOS reference](https://search.nixos.org/options?query=services.gnome.gnome-keyring.).
  - [security.polkit @ NixOS reference](https://search.nixos.org/options?query=security.polkit.).
  - [security.pam.services @ NixOS reference](https://search.nixos.org/options?query=security.pam.services.).

  ## 🙇 Acknowledgements

  - [Niri @ Official NixOS Wiki](https://wiki.nixos.org/wiki/Niri).
  - [Niri @ ArchLinux Wiki](https://wiki.archlinux.org/title/Niri).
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

  cfg = config.biapy.programs.niri;
in
{
  options.biapy.programs.niri.enable = mkEnableOption "Niri destop environment";

  config = mkIf cfg.enable {
    biapy.security.polkit.enable = mkDefault true;
    programs = {
      niri.enable = mkDefault true;
      waybar.enable = mkDefault true; # top bar
    };

    security.pam.services.swaylock = { };

    services = {
      gnome.gnome-keyring.enable = mkDefault true; # secret service

      # Todo, use facter do detect acceleration sensor
      iio-niri.enable = mkDefault false;
    };

    # Enable XDG Portal wayland-root integration
    xdg.portal.wlr.enable = mkDefault true;

    environment.systemPackages = with pkgs; [
      alacritty
      fuzzel
      swaylock
      mako
      swayidle
    ];

    environment.defaultPackages = with pkgs; [
      # input-leap # Keyboard & Mouse sharing
      scrot # Command-line screenshot
      grim # srceenshot tool
      xwayland-satellite
    ];
  };
}
