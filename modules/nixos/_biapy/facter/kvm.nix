/**
  # NixOS KVM facter module

  Turn on qemu guest agent if virtualization is KVM.

  ## 📝 Documentation

  ### ❄️ NixOS

  - [services.qemuGuest @ NixOS reference](https://search.nixos.org/options?query=services.qemuGuest.).
*/
{ config, lib, ... }:
let
  inherit (config.hardware.facter) report;
  inherit (lib.modules) mkIf mkDefault;
  inherit (lib.options) mkEnableOption;

  cfg = config.biapy.facter.detected.kvm;
in
{
  options.biapy.facter.detected.kvm.enable = mkEnableOption "facter's kvm detection" // {
    default = report ? virtualisation && "kvm" == report.virtualisation;
    defaultText = "hardware dependent";
  };

  config = mkIf cfg.enable {
    services.qemuGuest.enable = mkDefault true;
  };
}
