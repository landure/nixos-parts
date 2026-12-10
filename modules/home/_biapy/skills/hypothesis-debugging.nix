/**
  # Hypothesis Debugging

  An agent skill for hypothesis-driven debugging: one testable hypothesis at
  a time, logged and validated in a CSV loop.

  ## 🛠️ Tech Stack

  - [Hypothesis Debugging @ GitHub](https://github.com/ioma8/hypothesis-debugging).

  ## 🙇 Acknowledgements

  - [Hypothesis Debugging @ GitHub](https://github.com/ioma8/hypothesis-debugging) by Jakub Kolcar.
  - [LLM assisted reverse engineering @ Slow Chronicle](https://web.archive.org/web/20261126042147/https://www.slowchronicle.com/posts/llm-assisted-reverse-engineering).
*/
{
  config,
  lib,
  pkgs,
  ...
}:
let
  inherit (lib.modules) mkDefault mkIf;
  inherit (lib.options) mkEnableOption mkPackageOption;

  cfg = config.biapy.skills.hypothesis-debugging;

  inherit (cfg) package;

in
{
  options.biapy.skills.hypothesis-debugging = {
    enable = mkEnableOption "Hypothesis Debugging agent skill";

    package = mkPackageOption pkgs.biapy-parts "hypothesis-debugging" { };
  };

  config = mkIf cfg.enable {
    biapy.ai.skills.skills."hypothesis-debugging" =
      mkDefault "${package}/share/skills/hypothesis-debugging";
  };
}
