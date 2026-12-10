/**
  # Wondel.ai Skills

  Install selected skills from Wondel.ai's skills collection.

  ## 🛠️ Tech Stack

  - [Wondel.ai Skills homepage](https://skills.wondel.ai/)
    ([Wondel.ai skills @ GitHub](https://github.com/wondelai/skills)).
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

  cfg = config.biapy.skills.wondelai-skills;

  inherit (cfg) package;

  skillNames = builtins.attrNames (
    filterAttrs (_: type: type == "directory") (builtins.readDir "${package}/share/skills")
  );
in
{
  options.biapy.skills.wondelai-skills = {
    enable = mkEnableOption "Wondel.ai agent skills";

    package = mkPackageOption pkgs.biapy-parts "wondelai-skills" { };

    skills = mkOption {
      type = listOf (enum skillNames);
      default = [
        "37signals-way"
        "clean-architecture"
        "clean-code"
        "ddia-systems"
        "design-code-architecture"
        "domain-driven-design"
        "improve-code-quality"
        "pragmatic-programmer"
        "refactoring-patterns"
        "release-it"
        "remove-technical-debt"
        "software-design-philosophy"
        "system-design"
        "working-with-legacy-code"
      ];
      description = "The Wondel.ai skills to install.";
      example = [
        "clean-code"
        "system-design"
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
