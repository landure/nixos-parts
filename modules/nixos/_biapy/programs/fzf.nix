/**
  # fzf

  fzf fuzzy finder, with custom setup & aliases

  ## 🛠️ Tech Stack

  - [fzf homepage](https://junegunn.github.io/fzf/)
    ([fzf @ GitHub](https://github.com/junegunn/fzf)).
  - [fd @ GitHub](https://github.com/sharkdp/fd).
  - [bat @ GitHub](https://github.com/sharkdp/bat).
  - [ripgrep (rg) @ GitHub](https://github.com/BurntSushi/ripgrep).

  ## 📝 Documentation

  ### ❄️ NixOS

  - [programs.fzf @ NixOS reference](https://search.nixos.org/options?query=programs.fzf).

  ## 🙇 Acknowledgements

  - [FZF vs Skim (October 2025): which fuzzy finder should power your terminal? @ GitgasBlade](https://gigasblade.blogspot.com/2025/10/fzf-vs-skim-october-2025-which-fuzzy.html).
  - [Use CLI like a modern tech bro @ tsukie.com](https://www.tsukie.com/en/technologies/use-cli-like-a-modern-tech-bro/).
*/
{
  config,
  lib,
  pkgs,
  ...
}:
let
  inherit (lib.meta) getExe;
  inherit (lib.modules) mkIf mkDefault;
  inherit (lib.options) mkEnableOption;

  cfg = config.biapy.programs.fzf;
in
{
  options.biapy.programs.fzf.enable = mkEnableOption "fzf fuzzy finder";

  config = mkIf cfg.enable {
    environment.defaultPackages = [
      pkgs.fd
      pkgs.ripgrep
      pkgs.biapy-parts.killf
      pkgs.biapy-parts.ff
      pkgs.biapy-parts.fzd
    ];

    biapy.programs.bat.enable = mkDefault true;

    programs.fzf = {
      enable = mkDefault true;
      # Shell history and completion using fzf in OS.
      keybindings = mkDefault true;
      fuzzyCompletion = mkDefault true;

      defaultCommand = "${getExe pkgs.fd} --type 'f' --hidden --follow --exclude '.git'";
      defaultOptions = [
        "--height=40%"
        "--layout=reverse"
        "--border"
        "--info=inline"
        "--preview='${getExe config.programs.bat.package} --style=numbers --color=always --line-range :500 {}'"
        "--preview-window=right:60%:wrap"
      ];
    };
  };
}
