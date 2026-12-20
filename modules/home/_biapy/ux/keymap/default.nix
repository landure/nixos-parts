# Keymap settings
{ config, lib, ... }:
let
  inherit (lib.options) mkOption;
  inherit (lib.modules) mkIf mkDefault;
  inherit (lib.types) nullOr enum;
  inherit (lib.attrsets) attrNames;

  cfg = config.biapy.ux.keymap;

  keyboards = {
    "us-qwerty" = {
      layout = "us";
      variant = "qwerty";
    };
    "fr-qwerty" = {
      layout = "fr";
      variant = "qwerty";
    };
    "fr-azerty" = {
      layout = "fr";
      variant = "azerty";
    };
    "ergol" = {
      layout = "fr";
      variant = "ergol";
    };
    "ergol_iso" = {
      layout = "fr";
      variant = "ergol_iso";
    };
  };
in
{
  options.biapy.ux.keymap = mkOption {
    type = nullOr (enum (attrNames keyboards));
    default = null;
    description = ''
      What keymap to use.
    '';
  };

  config = mkIf (cfg != null) {
    home.keyboard = with keyboards [ cfg ]; {
      layout = mkDefault layout;
      variant = mkDefault variant;
    };
  };
}
