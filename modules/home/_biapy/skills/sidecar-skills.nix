/**
  # Sidecar Skills

  Agent skills shipped with the sidecar `.claude` folder.

  ## 🛠️ Tech Stack

  - [sidecar @ GitHub](https://github.com/marcus/sidecar).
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

  cfg = config.biapy.skills.sidecar-skills;

  package = pkgs.biapy-parts.sidecar-skills;

  skills = [
    "coordinate-agents"
    "create-adapter"
    "create-modal"
    "create-plugin"
    "create-prompt"
    "create-theme"
    "drag-pane"
    "feature-flags"
    "inline-editor"
    "keyboard-shortcuts"
    "merge-strategy"
    "port-herdr-integration"
    "profile-memory"
    "project-switching"
    "release-sidecar"
    "shell-integration"
    "sidecar-website"
    "ui-features"
    "worktree-switching"
  ];
in
{
  options.biapy.skills.sidecar-skills = {
    enable = mkEnableOption "sidecar skills";

    skills = mkOption {
      type = listOf (enum skills);
      default = skills;
      description = "The sidecar skills to install.";
      example = [
        "worktree-switching"
      ];
    };
  };

  config = mkIf cfg.enable {
    biapy.ai.skills.skills = builtins.listToAttrs (
      map (name: {
        inherit name;
        value = mkDefault "${package}/.claude/skills/${name}";
      }) cfg.skills
    );
  };
}
