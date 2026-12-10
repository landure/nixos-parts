/**
  # Addy Osmani Agent Skills

  Install selected skills from Addy Osmani's production-grade engineering
  skills for AI coding agents, covering the full software development
  lifecycle from spec to ship.

  ## 🛠️ Tech Stack

  - [Addy Osmani Agent Skills @ GitHub](https://github.com/addyosmani/agent-skills).
  - [Addy Osmani Agent Skills @ skills.addy.ie](https://skills.addy.ie).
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

  cfg = config.biapy.skills.addyosmani-agent-skills;

  inherit (cfg) package;

  skillNames = builtins.attrNames (
    filterAttrs (_: type: type == "directory") (builtins.readDir "${package}/share/skills")
  );
in
{
  options.biapy.skills.addyosmani-agent-skills = {
    enable = mkEnableOption "Addy Osmani agent skills";

    package = mkPackageOption pkgs.biapy-parts "addyosmani-agent-skills" { };

    skills = mkOption {
      type = listOf (enum skillNames);
      default = [
        "code-review-and-quality"
        "debugging-and-error-recovery"
        "documentation-and-adrs"
        "git-workflow-and-versioning"
        "planning-and-task-breakdown"
        "spec-driven-development"
        "test-driven-development"
      ];
      description = "The Addy Osmani agent skills to install.";
      example = [
        "accessibility-engineering"
        "performance-optimization"
        "shipping-and-launch"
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
