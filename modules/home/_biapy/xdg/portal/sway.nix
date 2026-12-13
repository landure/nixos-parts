/**
  # Sway's XDG Desktop Portal

  XDG Desktop portal configuration for sway desktop.

  ## 🛠️ Tech Stack

  - [XDG Desktop Portal homepage](https://flatpak.github.io/xdg-desktop-portal/)
    ([XDG Desktop Portal @ GitHub](https://github.com/flatpak/xdg-desktop-portal/)).

  ### 🧩 Portal Backends

  - [xdg-desktop-portal-gtk @ GitHub](https://github.com/flatpak/xdg-desktop-portal-gtk).
  - [xdg-desktop-portal-wlr @ GitHub](https://github.com/emersion/xdg-desktop-portal-wlr).
  - [xdg-desktop-portal-luminous @ GitHub](https://github.com/waycrate/xdg-desktop-portal-luminous).
  - [xdg-desktop-portal-shana @ GitHub](https://github.com/Decodetalkers/xdg-desktop-portal-shana).
  - [xdg-desktop-portal-generic @ GitHub](https://github.com/lamco-admin/xdg-desktop-portal-generic).

  ## 📝 Documentation

  ### 🏠 Home Manager

  - [xdg.portal @ Home Manager](https://nix-community.github.io/home-manager/options.xhtml#opt-xdg.portal.enable).
  - [xdg.portal @ NixOS reference](https://search.nixos.org/options?source=home_manager&query=xdg.portal.).

  ## 🙇 Acknowledgements

  - [Configuring Sway and XDG-Portals for OBS @ GitHub](https://github.com/rjljones/sway-xdg-portal-tutorial).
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

  settingsFormat = pkgs.formats.toml { };

  cfg = config.biapy.xdg.portal.sway;
in
{
  options.biapy.xdg.portal.sway.enable = mkEnableOption "Sway's XDG desktop portal";

  config = mkIf cfg.enable {
    biapy.xdg.portal.enable = mkDefault true;

    xdg.portal = {
      config = {
        sway = {
          default = mkDefault [
            "gtk"
          ];
          # Use luminous instead.
          # "org.freedesktop.impl.portal.Screenshot" = mkDefault "wlr";
          # "org.freedesktop.impl.portal.ScreenCast" = mkDefault "wlr";

          "org.freedesktop.impl.portal.RemoteDesktop" = mkDefault "luminous";
          "org.freedesktop.impl.portal.ScreenCast" = mkDefault "luminous";
          "org.freedesktop.impl.portal.Screenshot" = mkDefault "luminous";
          "org.freedesktop.impl.portal.Settings" = mkDefault "luminous";
          "org.freedesktop.impl.portal.Background" = mkDefault "luminous";
          "org.freedesktop.impl.portal.Clipboard" = mkDefault "luminous";
          "org.freedesktop.impl.portal.Usb" = mkDefault "luminous";

          # Use generic's input capture till luminous one works.
          "org.freedesktop.impl.portal.InputCapture" = mkDefault "generic";
        };
      };

      extraPortals = with pkgs; [
        xdg-desktop-portal-gtk
        xdg-desktop-portal-wlr
        xdg-desktop-portal-generic
        xdg-desktop-portal-luminous
      ];
    };

    xdg.configFile."xdg-desktop-portal-luminous/config.toml".source = mkDefault (
      settingsFormat.generate "xdg-desktop-portal-luminous-config.toml" {
        color_scheme = "dark"; # can also be "light"
        accent_color = "#880022";
        contrast = "higher"; # enable higher contrast
        reduced_motion = "reduced"; # enable reduced motion
        screenshot_permission_check = false; # disable the permission check dialog
        remote_permission_check = true; # if set as false, will always try to skip the dialog, if there is only one screen
        usb_permission_check = true; # if set as false, will always try to skip the dialog
      }
    );
  };
}
