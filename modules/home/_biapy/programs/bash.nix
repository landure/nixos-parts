/**
  # Bash shell

  ## 🛠️ Tech Stack

  - [Bash homepage](https://www.gnu.org/software/bash/).

  ## 📝 Documentation

  ### 🏠 Home Manager

  - [programs.bash @ NixOS reference](https://search.nixos.org/options?query=programs.bash&source=home_manager).
  - [programs.bash @ Home Manager](https://nix-community.github.io/home-manager/options.xhtml#opt-programs.bash.enable).
  - [home.shell.enableBashIntegration @ Home Manager](https://nix-community.github.io/home-manager/options.xhtml#opt-home.shell.enableBashIntegration).

  ## 🙇 Acknowledgements

  - [Tip 3: Create a `tmp` Alias @ David McKay's dev.to](https://dev.to/rawkode/tip-3-create-a-tmp-alias-f6h).
*/
{
  config,
  lib,
  pkgs,
  ...
}:
let
  inherit (lib.modules) mkDefault mkIf;
  inherit (lib.options) mkEnableOption mkOption;
  inherit (lib.types) bool;

  cfg = config.biapy.programs.bash;

  homeManagerSessionVars = "${config.home.profileDirectory}/etc/profile.d/hm-session-vars.sh";
in
{
  options.biapy.programs.bash = {
    enable = mkEnableOption "bash";

    withSkill = mkOption {
      type = bool;
      default = true;
      description = "Install bash-pro, bash-linux, bash-defensive-patterns, and bash-scripting agent skills.";
    };
  };

  config = mkIf cfg.enable {
    biapy.ai.skills.skills = mkIf cfg.withSkill {
      bash-pro = mkDefault (pkgs.biapy-parts.sickn33-agentic-awesome-skills + "/share/skills/bash-pro");
      bash-linux = mkDefault (
        pkgs.biapy-parts.sickn33-agentic-awesome-skills + "/share/skills/bash-linux"
      );
      bash-defensive-patterns = mkDefault (
        pkgs.biapy-parts.sickn33-agentic-awesome-skills + "/share/skills/bash-defensive-patterns"
      );
    };

    programs = {
      bash = {
        enable = mkDefault true;
        enableCompletion = mkDefault true;
        enableVteIntegration = mkDefault true;
        # bashrcExtra = mkDefault ''
        #   # Load "''${HOME}/.config/bash/bashrc.bash"
        #   [[ -e "''${XDG_CONFIG_HOME:-"''${HOME}/.config"}/bash/bashrc.bash" ]] &&
        #     source "''${XDG_CONFIG_HOME:-"''${HOME}/.config"}/bash/bashrc.bash"
        # '';

        initExtra = mkDefault ''
          [[ -f "${homeManagerSessionVars}" ]] && source "${homeManagerSessionVars}"
        '';

        shellAliases.tmp = mkDefault ''cd "$(mktemp -d)"'';
      };
    };
  };
}
