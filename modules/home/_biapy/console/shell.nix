/**
  # Shell settings (history manager)

  Select the shell history manager bound to Ctrl-R.
*/
{
  config,
  lib,
  ...
}:
let
  inherit (lib.modules) mkIf mkDefault;
  inherit (lib.options) mkOption;
  inherit (lib.types) enum nullOr;

  cfg = config.biapy.console.shell;
in
{
  options.biapy.console.shell.historyManager = mkOption {
    type = nullOr (enum [
      "fzf"
      "mcfly"
      "atuin"
    ]);
    default = "fzf";
    description = "Shell history tool that owns Ctrl-R.";
  };

  config = mkIf (cfg.historyManager != null) {
    # A non-fzf history manager owns Ctrl-R; disable fzf's binding.
    programs.fzf.historyWidget = mkIf (cfg.historyManager != "fzf") { command = mkDefault ""; };

    # fzf owns Ctrl-R; keep Atuin from binding it too.
    programs.atuin =
      (mkIf (cfg.historyManager != "atuin") { flags = mkDefault [ "--disable-ctrl-r" ]; })
      // (mkIf (cfg.historyManager == "atuin") { enable = mkDefault true; });

    # McFly has no Ctrl-R-only option; disable its shell integration when
    # another tool owns Ctrl-R.
    biapy.programs = {
      fzf = mkIf (cfg.historyManager == "fzf") { enable = mkDefault true; };
      mcfly.enable = mkDefault (cfg.historyManager == "mcfly");
    };
  };
}
