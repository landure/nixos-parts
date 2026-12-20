/**
  # Office tools

  ## 🛠️ Tech Stack

  - [Wine homepage](https://www.winehq.org/).
  - [winetricks @ GitHub](https://github.com/Winetricks/winetricks).
  - [Darling homepage](https://darlinghq.org/)
    ([Darling @ GitHub](https://github.com/darlinghq/darling)).
  - [evince @ GNOME's GitLab](https://gitlab.gnome.org/GNOME/evince).
  - [Hunspell homepage](https://hunspell.github.io/)
    ([Hunspell @ GitHub](https://github.com/hunspell/hunspell)).
  - [LibreOffice homepage](https://www.libreoffice.org/).

  ## 📝 Documentation

  ### 🏠 Home Manager

  - [programs.libreoffice @ Home Manager](https://nix-community.github.io/home-manager/options/home-manager/programs/libreoffice.html).

  ## 🙇 Acknowledgements

  - [LibreOffice @ Official NixOS Wiki](https://wiki.nixos.org/wiki/LibreOffice).
  - [Wine @ Official NixOS Wiki](https://wiki.nixos.org/wiki/Wine).
  - [Wine @ NixOS Wiki](https://nixos.wiki/wiki/Wine).
*/
{
  config,
  lib,
  pkgs,
  ...
}:
let
  inherit (lib.options) mkEnableOption;
  inherit (lib.modules) mkDefault mkIf;

  cfg = config.biapy.desktop.office;
in
{
  options.biapy.desktop.office.enable = mkEnableOption "Office tools";

  config = mkIf cfg.enable {
    home.packages = with pkgs; [
      wineWowPackages.waylandFull
      winetricks
      darling-dmg
      hunspell
      hunspellDicts.en_US
      hunspellDicts.fr-moderne
      hunspellDicts.fr-classique
      hunspellDicts.fr-reforme
      evince
    ];

    programs.libreoffice.enable = mkDefault true;
  };
}
