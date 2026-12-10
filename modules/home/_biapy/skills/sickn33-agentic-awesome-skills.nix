/**
  # Sickn33 Agentic Awesome Skills

  Install selected skills from sickn33's agentic-awesome-skills collection.

  ## 🛠️ Tech Stack

  - [Agentic Awesome Skills (AAS) homepage](https://aaskills.tech/)
    ([Agentic Awesome Skills (AAS) @ GitHub](https://github.com/sickn33/agentic-awesome-skills)).
*/
{
  config,
  lib,
  pkgs,
  ...
}:
let
  inherit (lib.attrsets) filterAttrs;
  inherit (lib.modules) mkIf;
  inherit (lib.options) mkEnableOption mkOption mkPackageOption;
  inherit (lib.types) enum listOf;

  cfg = config.biapy.skills.sickn33-agentic-awesome-skills;

  inherit (cfg) package;

  skillNames = builtins.attrNames (
    filterAttrs (_: type: type == "directory") (builtins.readDir "${package}/share/skills")
  );
in
{
  options.biapy.skills.sickn33-agentic-awesome-skills = {
    enable = mkEnableOption "sickn33 agentic awesome skills";

    package = mkPackageOption pkgs.biapy-parts "sickn33-agentic-awesome-skills" { };

    skills = mkOption {
      type = listOf (enum skillNames);
      default = [ ];
      description = "The agentic-awesome-skills to install.";
      example = [
        "bash-pro"
        "bash-linux"
      ];
    };
  };

  config = mkIf cfg.enable {
    biapy.ai.skills.skills = builtins.listToAttrs (
      map (name: {
        inherit name;
        value = "${package}/share/skills/${name}";
      }) cfg.skills
    );
  };
}
