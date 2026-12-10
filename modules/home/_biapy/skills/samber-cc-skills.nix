/**
  # samber cc-skills

  Install selected skills from samber's cc-skills collection.

  ## 🛠️ Tech Stack

  - [samber/cc-skills @ GitHub](https://github.com/samber/cc-skills).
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

  cfg = config.biapy.skills.samber-cc-skills;

  inherit (cfg) package;

  skillNames = builtins.attrNames (
    filterAttrs (_: type: type == "directory") (builtins.readDir "${package}/share/skills")
  );
in
{
  options.biapy.skills.samber-cc-skills = {
    enable = mkEnableOption "samber cc-skills agent skills";

    package = mkPackageOption pkgs.biapy-parts "samber-cc-skills" { };

    skills = mkOption {
      type = listOf (enum skillNames);
      default = [
        "humaniseur-fr"
        "humanizer-en-asd-ste100"
        "skill-progressive-disclosure-design"
        "technical-article-writer"
      ];
      description = "The samber cc-skills to install.";
      example = [
        "technical-article-writer"
        "chrome-extension"
        "conventional-git"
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
