/**
  # Modern Web Guidance

  Keep your coding agent up to date with the latest web best practices.

  Installs the upstream skills (`modern-web-guidance` and
  `chrome-extensions`) and the `modern-web-guidance` CLI, which serves
  the guidance from an offline search index — no network access and no
  `npx` round-trip at query time.

  ## 🛠️ Tech Stack

  - [Modern Web Guidance @ Chrome for Developers](https://developer.chrome.com/docs/modern-web-guidance)
    ([modern-web-guidance @ GitHub](https://github.com/GoogleChrome/modern-web-guidance)).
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

  cfg = config.biapy.skills.modern-web-guidance;

  inherit (cfg) package;

  skillNames = builtins.attrNames (
    filterAttrs (_: type: type == "directory") (builtins.readDir "${package}/share/skills")
  );
in
{
  options.biapy.skills.modern-web-guidance = {
    enable = mkEnableOption "Modern Web Guidance";

    package = mkPackageOption pkgs.biapy-parts "modern-web-guidance" { };

    skills = mkOption {
      type = listOf (enum skillNames);
      default = skillNames;
      description = "The Modern Web Guidance skills to install.";
      example = [
        "modern-web-guidance"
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

    # The CLI is called by the agent to search and retrieve guides.
    home.packages = [
      package
    ];
  };
}
