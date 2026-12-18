/**
  # command-line network tools

  ## 🛠️ Tech Stack

  - [doggo homepage](https://doggo.mrkaran.dev/)
    ([doggo @ GitHub](https://github.com/mr-karan/doggo)).
    is a modern `dig` written Go.
  - [NBping @ GitHub](https://github.com/hanshuaikang/NBping)
    is a `ping` tool in Rust with real-time data and visualizations.
  - [netop @ GitHub](https://github.com/ZingerLittleBee/netop)
    helps to watch network traffic with `bpf`.
  - [snitch @ GitHub](https://github.com/karol-broda/snitch)
    is a friendler `ss`/`netstat` for humans.

  ## 🙇 Acknowledgements

  - [dog @ GitHub](https://github.com/ogham/dog).
  - [iproute2 @ kernel.org's git](https://git.kernel.org/pub/scm/network/iproute2/iproute2.git/about/)
    provides `ss`.
*/
{
  config,
  lib,
  pkgs,
  ...
}:
let
  inherit (lib.modules) mkIf;
  inherit (lib.options) mkEnableOption;

  cfg = config.biapy.console.network;
in
{
  options.biapy.console.network.enable = mkEnableOption "command-line network tools";

  config = mkIf cfg.enable {
    environment.defaultPackages = with pkgs; [
      doggo
      nbping
      netop
      snitch # ss alternative

      biapy-parts.pktz
    ];
  };
}
