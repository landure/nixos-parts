/**
  # Network tools for desktop environments.

  ## 🛠️ Tech Stack

  - [OpenSnitch @ GitHub](https://github.com/evilsocket/opensnitch).
  - [Sniffnet homepage](https://sniffnet.net/)
    [Sniffnet @ GitHub](https://github.com/gyulyvgc/sniffnet)
    is an application to comfortably monitor your network traffic.

    ## 📝 Documentation

    ### 🏠 Home Manager

    - [services.opensnitch-ui @ Home Manager Configuration Options](https://nix-community.github.io/home-manager/options.xhtml#opt-services.opensnitch-ui.enable).

    ## 🙇 Acknowledgements

    - [FireHOL homepage](https://firehol.org/).
    - [Wireshark homepage](https://www.wireshark.org/).
*/
{
  config,
  lib,
  osConfig,
  pkgs,
  ...
}:
let
  inherit (lib.options) mkEnableOption;
  inherit (lib.modules) mkDefault mkIf;

  cfg = config.biapy.desktop.network;
in
{
  options.biapy.desktop.network.enable = mkEnableOption "network tools";

  config = mkIf cfg.enable {
    home.packages = with pkgs; [
      sniffnet
    ];

    services.opensnitch-ui.enable = mkDefault (osConfig.services.opensnitch.enable or false);
  };
}
