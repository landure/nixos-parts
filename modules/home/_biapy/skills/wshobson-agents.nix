/**
  # wshobson/agents

  Install selected skills from wshobson's agent skills and plugin collection.

  ## 🛠️ Tech Stack

  - [wshobson/agents @ GitHub](https://github.com/wshobson/agents).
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

  cfg = config.biapy.skills.wshobson-agents;

  inherit (cfg) package;

  skillNames = builtins.attrNames (
    filterAttrs (_: type: type == "directory") (builtins.readDir "${package}/share/skills")
  );
in
{
  options.biapy.skills.wshobson-agents = {
    enable = mkEnableOption "wshobson agent skills";

    package = mkPackageOption pkgs.biapy-parts "wshobson-agents" { };

    skills = mkOption {
      type = listOf (enum skillNames);
      default = [
        "bash-defensive-patterns"
        "code-review-excellence"
        "deployment-pipeline-design"
        "error-handling-patterns"
        "github-actions-templates"
        "gitlab-ci-patterns"
        "sast-configuration"
        "secrets-management"
        "shellcheck-configuration"
      ];
      description = "The wshobson agent skills to install.";
      example = [
        "bash-defensive-patterns"
        "shellcheck-configuration"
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
