/**
  # Email tools

  ## 🛠️ Tech Stack

  - [Hyperbox homepage](https://hyperbox.email/)
    ([Hyperbox @ GitHub](https://github.com/daedlock/hyperbox))
    is a fast email client for the modern human, written in Rust.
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

  cfg = config.biapy.desktop.email;
in
{
  options.biapy.desktop.email.enable = mkEnableOption "Email tools";

  config = mkIf cfg.enable {
    home.packages = with pkgs; [
      biapy-parts-inputs.hyperbox.hyperbox
    ];
  };
}
