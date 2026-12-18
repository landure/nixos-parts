/**
  # Bash shell

  ## 🛠️ Tech Stack

  - [Bash homepage](https://www.gnu.org/software/bash/).

  ## 📝 Documentation

  ### 🏠 Home Manager

  - [programs.bash @ NixOS reference](https://search.nixos.org/options?query=programs.bash).

  ## 🙇 Acknowledgements

  - [Tip 3: Create a `tmp` Alias @ David McKay's dev.to](https://dev.to/rawkode/tip-3-create-a-tmp-alias-f6h).
*/
{
  config,
  lib,
  ...
}:
let
  inherit (lib.modules) mkDefault mkIf;
  inherit (lib.options) mkEnableOption;

  cfg = config.biapy.programs.bash;
in
{
  options.biapy.programs.bash.enable = mkEnableOption "bash";

  config = mkIf cfg.enable {
    programs = {
      bash = {
        enable = mkDefault true;
        enableCompletion = mkDefault true;
        vteIntegration = mkDefault config.services.xserver.enable;

        shellAliases.tmp = mkDefault ''cd "$(mktemp -d)"'';
      };
    };
  };
}
