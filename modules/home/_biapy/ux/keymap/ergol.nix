/**
  ## Ergo-L

  Ergonomic keyboard layout for french, english, and code.

  ## 🛠️ Tech Stack

  - [Ergo-L homepage](https://ergol.org/).

  ## 🙇 Acknowledgements

  - [Sway on NixOS via Home Manager @ Joseph LaFreniere](https://lafreniere.xyz/docs/nix-home-manager-sway.html).
*/
{ config, lib, ... }:
let
  inherit (lib.modules) mkIf mkDefault;
  inherit (lib.lists) elem;

  swayConfig = config.wayland.windowManager.sway.config;
in
{
  config =
    mkIf
      (
        config.home.keyboard != null
        && elem config.home.keyboard.variant [
          "ergol"
          "ergol_iso"
        ]
      )
      {

        home = {
          sessionVariables = {
            # Fix Ergol dead key triggering two times after pressing it once,
            # @see https://github.com/Nuclear-Squid/ergol/issues/177
            INPUT_METHOD = mkDefault "ibus";
            GTK_IM_MODULE = mkDefault "ibus";
            QT_IM_MODULE = mkDefault "ibus";
            XMODIFIERS = mkDefault "@im=ibus";
          };
        };

        programs = {
          tray-tui.settings.key_map = {
            l = mkDefault "focus_left";
            r = mkDefault "focus_down";
            t = mkDefault "focus_up";
            i = mkDefault "focus_right";
          };

          mpv.bindings = {
            # @see https://mpv.io/manual/stable/#input-key-bindings
            "l" = mkDefault "seek -1";
            "r" = mkDefault "seek -5";
            "t" = mkDefault "seek +5";
            "i" = mkDefault "seek +1";
          };
        };
        # @see https://man.archlinux.org/man/sway-input.5
        wayland.windowManager.sway.config = {
          input = {
            "*" = {
              xkb_layout = mkDefault config.home.keyboard.layout;
              xkb_variant = mkDefault config.home.keyboard.variant;
            };

            # ZSA Moonlander keyboard
            "12951:6505:ZSA_Technology_Labs_Moonlander_Mark_I".xkb_variant = mkDefault "ergol";
            "12951:6505:ZSA_Technology_Labs_Moonlander_Mark_I_Keyboard".xkb_variant = mkDefault "ergol";
            "12951:6505:ZSA_Technology_Labs_Moonlander_Mark_I_Consumer_Control".xkb_variant = mkDefault "ergol";
            "12951:6505:ZSA_Technology_Labs_Moonlander_Mark_I_System_Control".xkb_variant = mkDefault "ergol";
          };

          # modifier = mkDefault "Mod4"; # Usually the Super/Windows key.

          left = mkDefault "l"; # Home row direction key for moving left.
          down = mkDefault "r"; # Home row direction key for moving desktop down.
          up = mkDefault "t"; # Home row direction key for moving up.
          right = mkDefault "i"; # Home row direction key for moving right.

          keybindings = mkDefault lib.attrsets.mergeAttrsList [
            (lib.attrsets.mergeAttrsList (
              map
                (
                  num:
                  let
                    ws = toString num;
                  in
                  {
                    "${swayConfig.modifier}+${ws}" = "workspace ${ws}";
                    "${swayConfig.modifier}+Shift+${ws}" = "move container to workspace ${ws}";
                  }
                )
                [
                  1
                  2
                  3
                  4
                  5
                  6
                  7
                  8
                  9
                  0
                ]
            ))

            (lib.attrsets.concatMapAttrs
              (direction: key: {
                "${swayConfig.modifier}+${key}" = "focus ${direction}";
                "${swayConfig.modifier}+Shift+${key}" = "move ${direction}";
              })
              {
                inherit (swayConfig)
                  left
                  down
                  up
                  right
                  ;
              }
            )
            {
              "${swayConfig.modifier}+Return" = "exec ${swayConfig.terminal}";
              "${swayConfig.modifier}+Shift+q" = "kill";
              "${swayConfig.modifier}+e" = "exec ${swayConfig.menu}";

              "${swayConfig.modifier}+Left" = "focus left";
              "${swayConfig.modifier}+Down" = "focus down";
              "${swayConfig.modifier}+Up" = "focus up";
              "${swayConfig.modifier}+Right" = "focus right";

              "${swayConfig.modifier}+Shift+Left" = "move left";
              "${swayConfig.modifier}+Shift+Down" = "move down";
              "${swayConfig.modifier}+Shift+Up" = "move up";
              "${swayConfig.modifier}+Shift+Right" = "move right";

              "${swayConfig.modifier}+v" = "splith";
              "${swayConfig.modifier}+b" = "splitv";
              "${swayConfig.modifier}+g" = "fullscreen toggle";
              "${swayConfig.modifier}+a" = "focus parent";

              "${swayConfig.modifier}+s " = "layout stacking";
              "${swayConfig.modifier}+c" = "layout tabbed";
              "${swayConfig.modifier}+o" = "layout toggle split";

              "${swayConfig.modifier}+f" = "fullscreen";

              "${swayConfig.modifier}+Shift+space" = "floating toggle";
              "${swayConfig.modifier}+space" = "focus mode_toggle";

              "${swayConfig.modifier}+Shift+minus" = "move scratchpad";
              "${swayConfig.modifier}+minus" = "scratchpad show";

              "${swayConfig.modifier}+Shift+c" = "reload";
              "${swayConfig.modifier}+Shift+o" =
                "exec swaynag -t warning -m 'You pressed the exit shortcut. Do you really want to exit sway? This will end your Wayland session.' -b 'Yes, exit sway' 'swaymsg exit'";

              "${swayConfig.modifier}+p" = "mode resize";
            }
          ];
        };
      };
}
