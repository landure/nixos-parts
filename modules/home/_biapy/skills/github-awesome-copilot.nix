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
  inherit (lib.modules) mkDefault mkIf;
  inherit (lib.options) mkEnableOption mkOption;
  inherit (lib.types) enum listOf;

  cfg = config.biapy.skills.github-awesome-copilot;

  package = pkgs.biapy-parts.github-awesome-copilot;

  skillNames = builtins.attrNames (builtins.readDir "${package}/skills");
in
{
  options.biapy.skills.github-awesome-copilot = {
    enable = mkEnableOption "GitHub awesome-copilot agent skills";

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
        value = mkDefault "${package}/skills/${name}";
      }) cfg.skills
    );
  };
}
