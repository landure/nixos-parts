/**
  # Ponytail

  Makes your AI agent think like the laziest senior dev in the room.
  The best code is the code you never wrote.

  ## 🛠️ Tech Stack

  - [Ponytail homepage](https://ponytail.dev/).
  - [Ponytail @ GitHub](https://github.com/DietrichGebert/ponytail).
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
  inherit (lib.options) mkEnableOption mkPackageOption;

  cfg = config.biapy.skills.ponytail;

  inherit (cfg) package;

  skillNames = builtins.attrNames (
    filterAttrs (_: type: type == "directory") (builtins.readDir "${package}/share/skills")
  );

in
{
  options.biapy.skills.ponytail = {
    enable = mkEnableOption "Ponytail";

    package = mkPackageOption pkgs.biapy-parts "ponytail" { };
  };

  config = mkIf cfg.enable {
    biapy.ai.skills.skills = builtins.listToAttrs (
      map (name: {
        inherit name;
        value = mkDefault "${package}/share/skills/${name}";
      }) skillNames
    );

    programs.opencode.settings = {
      plugins = [ "${package}/share/.opencode/plugins" ];
    };
  };
}
