/**
  # Files TUI tools

  ## 🛠️ Tech Stack

  - [bat @ GitHub](https://github.com/sharkdp/bat)
    is a `cat` clone with syntax highlighting and Git integration.
  - [procs @ GitHub](https://github.com/dalance/procs)
    is a modern replacement for `ps` written in Rust.
  - [zoxide @ GitHub](https://github.com/ajeetdsouza/zoxide)
    is a smarter `cd` command, inspired by `z` and `autojump`.
  - [rsync homepage](https://rsync.samba.org/)
    is an open source utility that provides fast incremental file transfer.
  - [lazyrsync homepage](https://lazyrsync.westpoint.io/)
    ([lazyrsync @ GitHub](https://github.com/westpoint-io/lazyrsync))
    is a friendly terminal UI for rsync.
  - [unp homepage](https://tracker.debian.org/pkg/unp)
    unpack (almost) everything with one command.

  ### `ls`

  - [eza homepage](https://eza.rocks/)
    ([eza @ GitHub](https://github.com/eza-community/eza))
    is a modern alternative to `ls`.

  ### `find`

  - [fd @ GitHub](https://github.com/sharkdp/fd)
    is a simple, fast, and user-friendly alternative to 'find'.

  ### `grep`

  - [ripgrep @ GitHub](https://github.com/BurntSushi/ripgrep)
    recursively searches directories for a regex pattern
    while respecting the `.gitignore`.

  ### `sed`

  - [sd - search & displace @ GitHub](https://github.com/chmln/sd)
    is an intuitive find & replace CLI (`sed` alternative).

  ### File managers

  - [yazi homepage](https://yazi-rs.github.io/)
    ([yazi @ GitHub](https://github.com/sxyazi/yazi))
    is a blazing fast terminal file manager written in Rust,
    based on async I/O.

  ### `du`

  - [dust @ GitHub](https://github.com/bootandy/dust)
    is a more intuitive version of `du` in rust.

  ### `df`

  - [duf @ GitHub](https://github.com/muesli/duf/)
    (Disk Usage/Free utility) is a better `df` alternative.
  - [dysk homepage](https://dystroy.org/dysk/)
    ([dysk @ GitHub](https://github.com/Canop/dysk)
    is a linux utility to get information on filesystems,
    like `df` but better.

  ## 📝 Documentation

  ### 🏠 Home Manager

  - [programs.yazi @ NixOS reference](https://search.nixos.org/options?query=programs.yazi.).
  - [programs.zoxide @ NixOS reference](https://search.nixos.org/options?squery=programs.zoxide.).

  ### 🎨 Stylix

  - [yazi @ Stylix](https://nix-community.github.io/stylix/options/modules/yazi.html).

  ## 🙇 Acknowledgements

  - [Awesome Alternatives in Rust @ GitHub](https://github.com/TaKO8Ki/awesome-alternatives-in-rust).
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

  cfg = config.biapy.console.files;
in
{
  options.biapy.console.files.enable = mkEnableOption "command-line files TUI tools";

  config = mkIf cfg.enable {

    environment.defaultPackages = with pkgs; [
      duf
      dust # du alternative
      dysk # df alternative
      fd
      procs
      ripgrep
      sd
      unp
      rsync
      lazyrsync

      biapy-parts.rgsd
    ];

    biapy.programs = {
      bat.enable = mkDefault true;
      eza.enable = mkDefault true;
    };

    programs = {
      yazi.enable = mkDefault true;
      # `z` is a smarter cd command, inspired by z and autojump.
      zoxide.enable = mkDefault true;
    };
  };
}
