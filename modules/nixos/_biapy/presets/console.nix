/**
  # Console (TUI) preset

  ## 🛠️ Tech Stack

  - [General Purpose Mouse homepage](https://www.nico.schottelius.org/software/gpm/)
    ([general purpose mouse (gpm) @ GitHub](https://github.com/telmich/gpm)).

  ## 📝 Documentation

  - [systemd-oomd.service, systemd-oomd — A userspace out-of-memory (OOM) killer @ systemd man pages](https://www.freedesktop.org/software/systemd/man/latest/systemd-oomd.service.html).

  ### ❄️ NixOS

  - [systemd.oomd @ NixOS reference](https://search.nixos.org/options?&query=services.oomd.).

  ## 🙇 Acknowledgements

  - [How to Configure systemd-oomd for Out-of-Memory Handling on Ubuntu @ OneUptime](https://oneuptime.com/blog/post/2026-03-02-how-to-configure-systemd-oomd-for-out-of-memory-handling-on-ubuntu/view).
*/
{ config, lib, ... }:
let
  inherit (lib.options) mkEnableOption;
  inherit (lib.modules) mkIf mkDefault;

  cfg = config.biapy.nixos-unified.nixos.presets.console;

in
{
  options = {
    biapy.nixos-unified.nixos.presets.console = {
      enable = mkEnableOption "console presets";
    };
  };

  config = mkIf cfg.enable {
    i18n.extraLocales = [ "fr_FR.UTF-8/UTF-8" ];
    time.timeZone = mkDefault "Europe/Paris";

    system.autoUpgrade.flake = mkDefault "github:landure/nixos-unified";

    biapy = {
      console = {
        docs.enable = mkDefault true;
        hardware.enable = mkDefault true;
        modern-cli.enable = mkDefault true;
      };
      programs.bash.enable = mkDefault true;
      services.openssh.enable = mkDefault true;
      system = {
        autoUpgrade.enable = mkDefault true;
        nix-sane-defaults.enable = mkDefault true;
        oomd.enable = mkDefault true;
      };
      stylix.enable = mkDefault true;
    };
  };
}
