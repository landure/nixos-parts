/**
  # Processes and monitoring tools

  ## 🛠️ Tech Stack

  - [BTOP++ @ GitHub](https://github.com/aristocratos/btop).
  - [inxi homepage](https://smxi.org/docs/inxi.htm)
    ([inxi @ Codeberg](https://codeberg.org/smxi/inxi)).
  - [iotop @ GitHub](https://github.com/Tomas-M/iotop)
    is a top utility for IO.
  - [procs @ GitHub](https://github.com/dalance/procs)
    is a modern replacement for ps written in Rust.
  - [witr playground](https://pranshuparmar.github.io/witr/)
    ([witr @ GitHub](https://github.com/pranshuparmar/witr))
    trace any process, port, container, or file back to what started it.

    ## 📝 Documentation

    ### ❄️ NixOS

    - [programs.iotop @ NixOS reference](https://search.nixos.org/options?query=programs.iotop.).
*/
{
  config,
  lib,
  pkgs,
  ...
}:
let
  inherit (lib.modules) mkDefault mkIf;
  inherit (lib.options) mkEnableOption;

  cfg = config.biapy.console.monitoring;
in
{
  options.biapy.console.monitoring.enable = mkEnableOption "monitoring TUI tools";

  config = mkIf cfg.enable {
    environment.defaultPackages = with pkgs; [
      btop
      procs # ps alternative
      witr # why is it running.
    ];

    programs.iotop.enable = mkDefault true;
  };
}
