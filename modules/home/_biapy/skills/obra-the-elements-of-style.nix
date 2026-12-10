/**
  # The Elements of Style

  Strunk's *The Elements of Style* (1918) as an agent skill for clear writing.

  ## 🛠️ Tech Stack

  - [The Elements of Style @ GitHub](https://github.com/obra/the-elements-of-style).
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

  cfg = config.biapy.skills.obra-the-elements-of-style;

  inherit (cfg) package;

  skillNames = builtins.attrNames (
    filterAttrs (_: type: type == "directory") (builtins.readDir "${package}/share/skills")
  );
in
{
  options.biapy.skills.obra-the-elements-of-style = {
    enable = mkEnableOption "The Elements of Style writing skill";

    package = mkPackageOption pkgs.biapy-parts "obra-the-elements-of-style" { };

    skills = mkOption {
      type = listOf (enum skillNames);
      default = [
        "writing-clearly-and-concisely"
      ];
      description = "The Elements of Style skills to install.";
      example = [
        "writing-clearly-and-concisely"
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
