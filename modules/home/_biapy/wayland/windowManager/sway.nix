/**
  # Sway

  Sway is a tiling Wayland compositor and a drop-in replacement for the
  i3 window manager for X11.
  It works with your existing i3 configuration and supports most of
  i3's features, plus a few extras.

  ## 🛠️ Tech Stack

  - [Sway homepage](https://swaywm.org/).
  - [SwayOSD @ GitHub](https://github.com/ErikReider/SwayOSD).

  ## 📝 Documentation

  ### 🏠 Home Manager

  - [wayland.windowManager.sway @ Home Manager](https://nix-community.github.io/home-manager/options/home-manager/wayland.html#opt-wayland.windowManager.sway.enable).
  - [wayland.windowManager.sway @ NixOS reference](https://search.nixos.org/options?source=home_manager&query=wayland.windowManager.sway.).

  ## 🙇 Acknowledgements

  - [Sway @ Wiki.NixOS.org](https://wiki.nixos.org/wiki/Sway).
  - [Running Sway and friends with home-manager systemd user services @ Déjà vu](https://blog.patapon.info/nixos-systemd-sway/).
  - [Useful add ons for sway @ GitHub](https://github.com/swaywm/sway/wiki/Useful-add-ons-for-sway).
  - [Configuring Sway and XDG-Portals for OBS @ GitHub](https://github.com/rjljones/sway-xdg-portal-tutorial).
*/
{
  config,
  lib,
  ...
}:
let
  inherit (lib.modules) mkDefault mkIf;
  inherit (lib.options) mkEnableOption mkOption;
  inherit (lib.strings) concatMapStringsSep;
  inherit (lib.types) listOf str;

  cfg = config.biapy.wayland.windowManager.sway;
in
{
  options.biapy.wayland.windowManager.sway = {
    enable = mkEnableOption "Sway";
    laptop = {
      enable = mkEnableOption "laptop lid bindswitches";
      displays = mkOption {
        type = listOf str;
        default = [
          "eDP-1"
          "DP-1"
        ];
        example = [
          "eDP-1"
          "DP-1"
        ];
        description = "Laptop displays to disable/enable on lid close/open.";
      };
    };
  };

  config = mkIf cfg.enable {
    biapy = {
      programs = {
        rofi.enable = mkDefault true;
      };

      services = {
        dbus.enable = mkDefault true;
        mako.enable = mkDefault true;
        swayidle.enable = mkDefault true;
      };

      desktop.terminalEmulators.enable = mkDefault true;

      xdg.portal.sway.enable = mkDefault true;
    };

    services.swayosd.enable = mkDefault true;

    wayland.windowManager.sway = {
      enable = mkDefault true;
      checkConfig = mkDefault true; # validates the generated config file.
      extraSessionCommands = ''
        [ -f "${config.home.profileDirectory}/etc/profile.d/hm-session-vars.sh" ] && . "${config.home.profileDirectory}/etc/profile.d/hm-session-vars.sh"
        # export PATH="${config.home.profileDirectory}/bin:$PATH"
        export SDL_VIDEODRIVER=wayland

        # needs qt5.qtwayland in systemPackages
        export QT_QPA_PLATFORM=wayland
        export QT_WAYLAND_DISABLE_WINDOWDECORATION="1"

        # Fix for some Java AWT applications (e.g. Android Studio),
        # use this if they aren't displayed properly:
        export _JAVA_AWT_WM_NONREPARENTING=1

        # NVIDIA Wayland Environment Variables
        export LIBVA_DRIVER_NAME=nvidia
        export __GLX_VENDOR_LIBRARY_NAME=nvidia
        export WLR_NO_HARDWARE_CURSORS=1
        export MOZ_ENABLE_WAYLAND=1

        export GBM_BACKEND=nvidia-drm
      '';

      # Sway configuration options.
      config = {
        # default workspace to show when sway is launched.
        defaultWorkspace = mkDefault "1";

        terminal = mkDefault "${config.biapy.desktop.terminalEmulators.default}"; # Default terminal to run.

        bars = mkDefault [ ];

        # Commands that should be executed at startup.
        startup = mkDefault [
          # {
          #  command = "systemctl --user restart waybar";
          #  always = true;
          # }
          # { command = "dropbox start"; }
          { command = "firefox"; }
          { command = config.biapy.desktop.terminalEmulators.default; }
        ];

        window = {
          # Hide window borders adjacent to the screen edges.
          hideEdgeBorders = mkDefault "smart";
          # Whether to show window titlebars.
          titlebar = mkDefault false;
        };

        floating.criteria = [
          {
            title = "Steam - Update News";
          }
          {
            class = "Pavucontrol";
          }
        ];

        focus = {
          # Whether focus should follow the mouse.
          # one of "yes", "no", "always" or boolean
          followMouse = mkDefault false;
          # warp mouse to the center of the window when switching focus to a
          # window on a different output. boolean or one of "container", "output"
          mouseWarping = mkDefault "container";
        };
        gaps = {
          # disable container borders on workspace with a single container.
          smartBorders = mkDefault "on";
          # disable all gaps (outer and inner) on workspace with a single container.
          smartGaps = mkDefault true;
        };

        workspaceAutoBackAndForth = mkDefault true;

        # assigns applications to workspaces based on criteria.
        assigns = {
          "1" = mkDefault [ { app_id = "firefox$"; } ];
          "0" = mkDefault [ { class = "^Ferdium$"; } ];
          "2" = mkDefault [ { class = "^Code$"; } ];
          "3" = mkDefault [
            { app_id = "^foot$"; }
            { app_id = "^com.mitchellh.ghostty$"; }
          ];
          "4" = mkDefault [ { class = "^Joplin$"; } ];
        };

        workspaceOutputAssign = mkDefault [
          {
            output = "HDMI-A-1";
            workspace = "0";
          }
          {
            output = "HDMI-A-1";
            workspace = "2";
          }
          {
            output = "HDMI-A-1";
            workspace = "4";
          }
          {
            output = "HDMI-A-1";
            workspace = "6";
          }
          {
            output = "DP-1";
            workspace = "1";
          }
          {
            output = "DP-1";
            workspace = "3";
          }
          {
            output = "DP-1";
            workspace = "5";
          }
          {
            output = "DP-1";
            workspace = "7";
          }
        ];

        # defines seat modules. See sway-input(5) for options.
        seat = {
          "*" = mkDefault {
            hide_cursor = "when-typing enable";
          };
        };

        bindswitches =
          if cfg.laptop.enable then
            {
              "lid:on" = {
                reload = true;
                locked = true;
                action = concatMapStringsSep "; " (d: "output ${d} disable") cfg.laptop.displays;
              };
              "lid:off" = {
                reload = true;
                locked = true;
                action = concatMapStringsSep "; " (d: "output ${d} enable") cfg.laptop.displays;
              };
            }
          else
            { };
      };

      # Allows to show a warning or error message with buttons
      swaynag.enable = mkDefault false;

      systemd = {
        # Whether to enable sway-session.target on sway startup.
        # This links to graphical-session.target.
        # Some important environment variables will be imported to systemd
        # and dbus user environment before reaching the target
        enable = mkDefault true;

        # enable autostart of applications using systemd-xdg-autostart-generator(8).
        xdgAutostart = mkDefault true;
        variables = mkDefault [
          "DISPLAY"
          "WAYLAND_DISPLAY"
          "SWAYSOCK"
          "XDG_CURRENT_DESKTOP"
          "XDG_SESSION_DESKTOP"
          "XDG_SESSION_TYPE"
          "NIXOS_OZONE_WL"
          "XCURSOR_THEME"
          "XCURSOR_SIZE"
        ];
      };
      wrapperFeatures = {
        gtk = mkDefault true;
        base = mkDefault true;
      };
    };
  };
}
