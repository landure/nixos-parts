/**
  # K3s

  ## 🛠️ Tech Stack

  - [K3s homepage](https://k3s.io/)
    ([K3s @ GitHub](https://github.com/k3s-io/k3s)).

  ## 📝 Documentation

  - [K3s module documentation @ GitHub](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/cluster/k3s/README.md).

  ### ❄️ NixOS

  - [services.k3s @ NixOS reference](https://search.nixos.org/options?query=services.k3s.).

  ## 🙇 Acknowledgements

  - [My NixOS K3S Cluster @ GitHub](https://github.com/niki-on-github/nixos-k3s).
*/
{ config, lib, ... }:
let
  inherit (lib.modules) mkDefault mkIf;
  inherit (lib.options) mkEnableOption;

  cfg = config.biapy.services.k3s;
in
{

  options.biapy.services.k3s.enable = mkEnableOption "K3s";

  config = mkIf cfg.enable {
    networking.firewall = {
      allowedTCPPorts = [
        6443 # k3s: required so that pods can reach the API server (running on port 6443 by default)
        # 2379 # k3s, etcd clients: required if using a "High Availability Embedded etcd" configuration
        # 2380 # k3s, etcd peers: required if using a "High Availability Embedded etcd" configuration
      ];

      allowedUDPPorts = [
        # 8472 # k3s, flannel: required if using multi-node for inter-node networking
      ];
    };

    services.k3s = {
      enable = mkDefault true;
      role = mkDefault "server";
      extraFlags = toString [
        # "--debug" # Optionally add additional args to k3s
      ];
    };
  };
}
