/**
  # Web-related tools for the console.

  ## 🛠️ Tech Stack

  - [ddgr @ GitHub(https://github.com/jarun/ddgr)
    is 🦆 DuckDuckGo from the terminal.
  - [gomuks @ GitHub](https://github.com/gomuks/gomuks)
    is a Matrix client written in Go.
  - [monolith @ GitHub](https://github.com/Y2Z/monolith)
    is a GUI/CLI tool and library for saving complete web pages
    as a single HTML file.
  - [readability-cli @ GitLab](https://gitlab.com/gardenappl/readability-cli)
    takes any HTML page and strips out unnecessary bloat
    by using Mozilla's Readability library.
  - [wiki-tui homepage](https://wiki-tui.net/latest/).

  ### Web browsers

  - [Chawan homepage](https://chawan.net/)
    ([Chawan @ sourcehut](https://sr.ht/~bptato/chawan/))
    is a TUI web browser.
  - [Nyala homepage](https://nyala.wimpys.world/)
    ([Nyala @ GitHub](https://github.com/wimpysworld/nyala))
    is Chromium rendered with Kitty graphics protocol.
  - [terminal-browser homepage](https://terminal-browser.com/)
    ([terminal-browser @ GitHub](https://github.com/zenbu-labs/terminal-browser))
    is a real browser that runs inside your terminal.
    It's Chromium rendered with the Kitty graphics protocol.

  ### email clients

  - [aerc @ sourcehut](https://sr.ht/~rjarry/aerc/)
    is an email client for your terminal.
  - [meli homepage](https://meli-email.org/)
    ([meli @ GitHub](https://github.com/meli/meli))
    is a terminal mail client.

  ### IRC clients

  - [irssi homepage](https://irssi.org/)
    is a modular text mode chat client. It comes with IRC support built in.
  - [senpai @ sourcehut](https://git.sr.ht/~delthas/senpai/).
  - [tiny @ GitHub](https://github.com/osa1/tiny)
    is an IRC client written in Rust.
  - [zuse @ GitHub](https://github.com/babycommando/zuse).

  ### RSS feed readers

  - [eilmeldung @ GitHub](https://github.com/christo-auer/eilmeldung)
    is a hand-made terminal RSS reader supporting many RSS providers, written in rust with love.
  - [nom @ GitHub](https://github.com/guyfedwards/nom)
    is a RSS reader for the terminal.
    Installed as `nomrss` to avoid clashing with `nix-output-monitor`.
  - [russ @ GitHub](https://github.com/ckampfe/russ)
    is a TUI RSS reader with vim-like controls and a local-first,
    offline-first focus.
  - [tuifeed @ GitHub](https://github.com/veeso/tuifeed)
    is a terminal feed reader with a fancy ui.

  ## 📝 Documentation

  ### 🏠 Home Manager

  - [programs.aerc @ Home Manager](https://nix-community.github.io/home-manager/options/home-manager/programs/aerc.html).
  - [programs.chawan @ Home Manager](https://nix-community.github.io/home-manager/options/home-manager/programs/chawan.html).
  - [programs.irssi @ Home Manager](https://nix-community.github.io/home-manager/options/home-manager/programs/irssi.html).
  - [programs.meli @ Home Manager](https://nix-community.github.io/home-manager/options/home-manager/programs/meli.html).
  - [programs.tiny @ Home Manager](https://nix-community.github.io/home-manager/options/home-manager/programs/tiny.html).

  ## 🙇 Acknowledgements

  - [Episode 619: The Trouble with TUIs @ Linux Unplugged](https://linuxunplugged.com/619)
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

  cfg = config.biapy.console.web;
in
{
  options.biapy.console.web.enable = mkEnableOption "Wayland command-line tools";

  config = mkIf cfg.enable {
    home.packages = with pkgs; [
      curl
      wget

      # gomuks # Matrix client (requires insecure olm library)
      monolith # Archiving a web page in a single HTML file
      readability-cli

      # RSS feed readers
      russ
      tuifeed

      # IRC clients
      zuse

      wiki-tui # TUI for browsing Wikipedia

      biapy-parts-inputs.llm-agents.terminal-browser
      biapy-parts-inputs.nyala.nyala
    ];

    biapy.programs = {
      ddgr.enable = mkDefault true;
      nom.enable = mkDefault true;
    };

    programs = {
      # aerc is an email client for your terminal.
      aerc.enable = mkDefault true;
      # Chawan is a TUI web browser.
      chawan.enable = mkDefault true;
      # meli is an TUI email client.
      meli.enable = mkDefault true;

      eilmeldung.enable = mkDefault true;

      # IRC clients
      irssi.enable = mkDefault true;
      tiny.enable = mkDefault true;

      senpai = {
        enable = mkDefault true;
        config = {
          address = mkDefault "libera.chat:6697";
          nickname = mkDefault "biapy";
        };
      };
    };
  };
}
