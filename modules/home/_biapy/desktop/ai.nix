/**
  # LLM GUIs

  ## 🛠️ Tech Stack

  - [Jan homepage](https://jan.ai/)
    ([Jan @ GitHub](https://github.com/menloresearch/jan)).
  - [LM Studio homepage](https://lmstudio.ai/).
*/
{
  config,
  lib,
  pkgs,
  ...
}:
let
  inherit (lib.attrsets) attrNames;
  inherit (lib.modules) mkIf;
  inherit (lib.options) mkEnableOption mkOption;
  inherit (lib.types) listOf enum;

  cfg = config.biapy.nixos-unified.home-manager.desktop.ai;

  tools = with pkgs; {
    "jan" = jan;
    "lmstudio" = lmstudio;
  };
in
{
  options.biapy.desktop.ai = {
    enable = mkEnableOption "LLM GUI tools";

    tools = mkOption {
      type = listOf (enum (attrNames tools));
      default = attrNames tools;
      description = ''
        What tools to install.
      '';
    };
  };

  config = mkIf cfg.enable {
    home.packages = map (name: tools.${name}) cfg.tools;
  };
}
