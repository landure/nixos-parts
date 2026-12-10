/**
  # Guard Skills

  Guard skills for coding agents: second-pass quality gates that catch the
  systematic failure modes of AI-generated code, tests, and docs.

  ## 🛠️ Tech Stack

  - [guard-skills @ GitHub](https://github.com/amElnagdy/guard-skills).
  - [guard-skills @ skills.sh](https://skills.sh/amElnagdy/guard-skills).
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

  cfg = config.biapy.skills.guard-skills;

  inherit (cfg) package;

  skillNames = builtins.attrNames (
    filterAttrs (_: type: type == "directory") (builtins.readDir "${package}/share/skills")
  );
in
{
  options.biapy.skills.guard-skills = {
    enable = mkEnableOption "guard skills";

    package = mkPackageOption pkgs.biapy-parts "guard-skills" { };

    skills = mkOption {
      type = listOf (enum skillNames);
      default = [
        "clean-code-guard"
        "docs-guard"
        "test-guard"
      ];
      description = "The guard skills to install.";
      example = [
        "clean-code-guard"
        "docs-guard"
        "test-guard"
        "wp-guard"
        "woo-guard"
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
