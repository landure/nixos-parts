/**
  # command-line and TUI hardware tools

  ## 🛠️ Tech Stack

  - [cyme @ GitHub](https://github.com/tuna-f1sh/cyme).
*/
{
  config,
  lib,
  pkgs,
  ...
}:
let
  inherit (lib.options) mkEnableOption;
  inherit (lib.modules) mkIf;

  cfg = config.biapy.console.hardware;
in
{
  options.biapy.console.hardware.enable = mkEnableOption "hardware tools";

  config = mkIf cfg.enable {
    home.packages = with pkgs; [
      cyme
      pkgs.biapy-parts.modparams
    ];
  };
}
