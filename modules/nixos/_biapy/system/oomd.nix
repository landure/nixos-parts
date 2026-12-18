/**
  # Systemd Out Of Memory daemon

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

  cfg = config.biapy.system.oomd;
in
{
  options.biapy.system.oomd.enable = mkEnableOption "Out-of-Memory Handling";

  config = mkIf cfg.enable {
    systemd.oomd = {
      enable = mkDefault true;

      enableRootSlice = mkDefault true;
      # enableSystemSlice = mkDefault true;
      enableUserSlices = mkDefault true;
    };
  };
}
