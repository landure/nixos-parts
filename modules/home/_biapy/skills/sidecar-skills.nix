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
  inherit (lib.attrsets) filterAttrs;
  inherit (lib.modules) mkDefault mkIf;
  inherit (lib.options) mkEnableOption mkOption mkPackageOption;
  inherit (lib.types) enum listOf;

  cfg = config.biapy.skills.sidecar-skills;

  inherit (cfg) package;

  skillNames = builtins.attrNames (
    filterAttrs (_: type: type == "directory") (builtins.readDir "${package}/.claude/skills")
  );
in
{
  options.biapy.skills.sidecar-skills = {
    enable = mkEnableOption "sidecar skills";

    package = mkPackageOption pkgs.biapy-parts "sidecar-skills" { };

    skills = mkOption {
      type = listOf (enum skillNames);
      default = skillNames;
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
