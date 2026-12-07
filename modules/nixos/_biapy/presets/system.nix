/**
  # Biapy minimal system preset

  - NTP client, sudo, kmscon, and optimized kernel.
  - fallback to older generation in case of boot failure.

  ## 📝 Documentation

  ### ❄️ NixOS

  - [boot.loader.systemd-boot.bootCounting @ NixOS reference](https://search.nixos.org/options?query=boot.loader.systemd-boot.bootCounting.).
*/
{ config, lib, ... }:
let
  inherit (lib.modules) mkDefault mkIf;
  inherit (lib.options) mkEnableOption;

  cfg = config.biapy.presets.system;
in
{
  options.biapy.presets.system.enable = mkEnableOption "Base system preset";

  config = mkIf cfg.enable {
    biapy = {
      networking.ntp.enable = mkDefault true;
      security.sudo.enable = mkDefault true;
      services.kmscon.enable = mkDefault true;
      system.kernel.enable = mkDefault true;
    };

    # Turn on fallback to older generation if the booted generation fails 3 times.
    boot.loader.systemd-boot.bootCounting.enable = mkDefault true;
  };
}
