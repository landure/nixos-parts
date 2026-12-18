/**
  # Home Manager Zsh

  ## 🛠️ Tech Stack

  - [Zsh homepage](https://www.zsh.org/).
  - [Zsh development homepage](https://zsh.sourceforge.io/).
  - [Zsh @ SourceForge](https://sourceforge.net/projects/zsh/).

  ### 💼 Plugin managers

  - [antidote homepage](https://antidote.sh/)
    ([antidote @ GitHub](https://github.com/mattmc3/antidote))
     is a Zsh plugin manager made from the ground up thinking about performance.
  - [Oh My Zsh homepage](https://ohmyz.sh/)
    ([Oh My Zsh @ GitHub](https://github.com/ohmyzsh/ohmyzsh))
    is an open source, community-driven framework for managing your zsh configuration.

  ### 🧩 Plugins

  - [zsh-history-substring-search @ GitHub](https://github.com/zsh-users/zsh-history-substring-search)
    is a clean-room implementation of the Fish shell's history search feature,
    where you can type in any part of any command from history
    and then press chosen keys, such as the UP and DOWN arrows,
    to cycle through matches.

  ## 📝 Documentation

  ### 🏠 Home Manager

  - [programs.zsh @ NixOS reference](https://search.nixos.org/options?query=programs.zsh).

  ## 🙇 Acknowledgements

  - [Zsh @ NixOS Official Wiki](https://wiki.nixos.org/wiki/Zsh).
  - [Unlimited history in zsh @ Stack Exchange](https://unix.stackexchange.com/a/273863).
  - [How do I use Oh-My-Zsh with antidote? #70 @ antidote's GitHub](https://github.com/mattmc3/antidote/discussions/70).
  - [Aliases @ Mastering ZSH's GitHub](https://github.com/rothgar/mastering-zsh/blob/master/docs/helpers/aliases.md).
  - [Tip 2: History Forgets Common Commands @ David McKay's dev.to](https://dev.to/rawkode/tip-2-history-forgets-common-commands-l5c).
  - [Tip 3: Create a `tmp` Alias @ David McKay's dev.to](https://dev.to/rawkode/tip-3-create-a-tmp-alias-f6h).
*/
{ config, lib, ... }:
let
  inherit (lib.modules) mkAfter mkIf mkDefault;
  inherit (lib.options) mkEnableOption;

  cfg = config.biapy.programs.zsh;
in
{
  options.biapy.programs.zsh.enable = mkEnableOption "zsh";

  config = mkIf cfg.enable {

    programs.zsh = {
      enable = mkDefault true;

      enableCompletion = mkDefault true;
      vteIntegration = mkDefault config.services.xserver.enable;
      autosuggestions.enable = mkDefault true;
      syntaxHighlighting.enable = mkDefault true;
      ohMyZsh.enable = mkDefault true;

      shellAliases = {
        ss = mkDefault "sudo ";
        ":q" = mkDefault "exit";
        ".." = mkDefault "cd ..";
        "..." = mkDefault "cd ../..";
        "-" = mkDefault "cd -";
        tmp = mkDefault ''cd "$(mktemp -d)"'';

        # Search through your command history and print the top 10 commands
        history-stat = mkDefault "history 0 | awk '{print $2}' | sort | uniq --count | sort --numeric-sort --reverse | head";
      };

      interactiveShellInit = mkAfter ''
        HISTORY_IGNORE='(rm *|pkill *|cp *|&|ls|[bf]g|exit|reset|clear|cd|cd..|cd ..|z|zi)'

        # pipe output to grep
        alias -g G='| rg'
        # pipe output to less
        alias -g L='| bat --plain'
        # pipe output to `wc` with option `-l`
        alias -g W='| wc --lines'
        # convert multiline output to single line and copy it to the system clipboard
        alias -g C="| tr --delimiter='\n' | wl-copy --primary --regular"
      '';

      histSize = mkDefault 10000000;
      histFile = mkDefault "\${HOME}/.zsh_history";

      setOptions = mkDefault [
        "APPEND_HISTORY"
        "BANG_HIST" # Treat the '!' character specially during expansion.
        "EXTENDED_HISTORY"
        "HIST_BEEP" # Beep when accessing nonexistent history.
        "HIST_EXPIRE_DUPS_FIRST"
        "HIST_FCNTL_LOCK"
        "HIST_FIND_NO_DUPS"
        "HIST_IGNORE_ALL_DUPS"
        "HIST_IGNORE_DUPS"
        "HIST_IGNORE_SPACE"
        "HIST_REDUCE_BLANKS" # Remove superfluous blanks before recording entry.
        "HIST_SAVE_NO_DUPS"
        "HIST_VERIFY" # Don't execute immediately upon history expansion.
        "INC_APPEND_HISTORY" # Write to the history file immediately, not when the shell exits.
        "SHARE_HISTORY"
      ];
    };
  };

}
