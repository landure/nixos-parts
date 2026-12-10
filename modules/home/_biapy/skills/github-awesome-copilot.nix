/**
  # GitHub awesome-copilot skills

  Install selected skills from GitHub's awesome-copilot collection.

  ## 🛠️ Tech Stack

  - [GitHub awesome-copilot @ GitHub](https://github.com/github/awesome-copilot).
  - [GitHub awesome-copilot homepage](https://awesome-copilot.github.com/).
*/
{
  config,
  lib,
  pkgs,
  ...
}:
let
  inherit (lib.attrsets) filterAttrs;
  inherit (lib.modules) mkDefault mkIf;
  inherit (lib.options) mkEnableOption mkOption mkPackageOption;
  inherit (lib.types) enum listOf;

  cfg = config.biapy.skills.github-awesome-copilot;

  inherit (cfg) package;

  skillNames = builtins.attrNames (
    filterAttrs (_: type: type == "directory") (builtins.readDir "${package}/share/skills")
  );
in
{
  options.biapy.skills.github-awesome-copilot = {
    enable = mkEnableOption "GitHub awesome-copilot agent skills";

    package = mkPackageOption pkgs.biapy-parts "github-awesome-copilot" { };

    skills = mkOption {
      type = listOf (enum skillNames);
      default = [
        "git-commit"
        "commit-message-storyteller"
      ];
      description = "The GitHub awesome-copilot skills to install.";
      example = [
        "git-commit"
        "commit-message-storyteller"
      ];
    };
  };

  config = mkIf cfg.enable {
    biapy.ai.skills.skills = builtins.listToAttrs (
      map (name: {
        inherit name;
        value = mkDefault "${package}/share/skills/${name}";
      }) cfg.skills
    );
  };
}
