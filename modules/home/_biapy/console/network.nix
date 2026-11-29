/**
  # command-line network tools

  ## 🛠️ Tech Stack

  - [cloudflare-speed-cli @ GitHub](https://github.com/kavehtehrani/cloudflare-speed-cli)
    is a CLI for internet speed test via cloudflare.
  - [dog-community homepage](https://dog.ramfield.net/)
    ([dog-community @ GitHub](https://github.com/Dj-Codeman/dog_community))
    is a modern `dig` written in Rust.
  - [doggo homepage](https://doggo.mrkaran.dev/)
    ([doggo @ GitHub](https://github.com/mr-karan/doggo)).
    is a modern `dig` written Go.
  - [gping @ GitHub](https://github.com/orf/gping)
    is `ping`, but with a graph.
  - [NBping @ GitHub](https://github.com/hanshuaikang/NBping)
    is a `ping` tool in Rust with real-time data and visualizations.
  - [NetWatch homepage](https://netwatchlabs.com/)
    ([NetWatch @ GitHub](https://github.com/matthart1983/netwatch))
    is a TUI providing real-time network diagnostics.
  - [netop @ GitHub](https://github.com/ZingerLittleBee/netop)
    helps to watch network traffic with `bpf`.
  - [quien @ GitHub](https://github.com/retlehs/quien)
    is a better `whois` and domain intelligence toolkit
  - [snitch @ GitHub](https://github.com/karol-broda/snitch)
    is a friendler `ss`/`netstat` for humans.
  - [Trippy homepage](https://trippy.rs/).
    ([Trippy @ GitHub](https://github.com/fujiapple852/trippy))
    combines the capabilities of `traceroute` and `ping`.
  - [ttl @ GitHub](https://github.com/lance0/ttl)
    is a fast, modern traceroute with real-time TUI, per-hop stats,
    ASN/geo lookup, ECMP detection, and MPLS label parsing. A better `mtr`.
  - [WTF is it? (wtfis) @ GitHub](https://github.com/pirxthepilot/wtfis)
    is a commandline tool that gathers information about a domain, FQDN,
    or IP address using various OSINT services.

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
  inherit (lib.meta) getExe;
  inherit (lib.modules) mkDefault mkIf;
  inherit (lib.options) mkEnableOption;

  cfg = config.biapy.console.network;
in
{
  options.biapy.console.network.enable = mkEnableOption "command-line network tools";

  config = mkIf cfg.enable {
    home = {
      shellAliases = {
        netop = "sudo ${getExe pkgs.netop}";
        pktz = "sudo ${getExe pkgs.biapy-parts.pktz}";
      };

      packages = with pkgs; [
        dogedns # dig alternative
        doggo
        fping
        gping # ping with data visualization
        nbping
        netop
        snitch # ss alternative
        trippy
        ttl
        wtfis

        (unstable.netwatch.overrideAttrs (
          finalAttrs: previousAttrs: {
            cargoTestFlags = (previousAttrs.cargoTestFlags or [ ]) ++ [
              "--"
              "--skip"
              "sandbox::linux::tests::parser_layer_leaves_fast_open_and_autobind_open"
            ];
          }
        ))
        unstable.cloudflare-speed-cli

        biapy-parts.nmdefib

        biapy-parts.quien

        biapy-parts.pktz
        biapy-parts.wtfi2
      ];
    };

    biapy.programs.trippy.enable = mkDefault true;
  };
}
