/**
  # Claude Code

  ## 🛠️ Tech Stack

  - [Codex @ GitHub](https://github.com/openai/codex).

  ## 📝 Documentation

  ### 🏠 Home Manager

  - [programs.claude-code @ Home Manager](https://nix-community.github.io/home-manager/options/home-manager/programs/claude-code.html).

  ## 🙇 Acknowledgements

  - [HUMAN=true @ CodeMine](https://blog.codemine.be/posts/2026/20260222-be-quiet/).
*/
{
  config,
  lib,
  pkgs,
  ...
}:
let
  inherit (lib.modules) mkDefault mkIf;
  inherit (lib.options) mkEnableOption;

  cfg = config.biapy.programs.claude-code;

in
{
  options.biapy.programs.claude-code.enable = mkEnableOption "Claude Code";

  config = mkIf cfg.enable {
    programs.claude-code = {
      enable = mkDefault true;

      package = mkDefault pkgs.biapy-parts-inputs.llm-agents.claude-code;

      settings = {
        env = {
          # @see https://blog.codemine.be/posts/2026/20260222-be-quiet/
          TURBO_NO_UPDATE_NOTIFIER = "1";
          AIKIDO_DISABLE = "true";
          SAFE_CHAIN_LOGGING = "silent";
          NO_COLOR = "1";
          CI = "true";
        };
      };
    };
  };
}
