/**
  # 🎨 Stylix

  Stylix is a comprehensive theming framework for the Nix ecosystem that
  automatically applies consistent color schemes, wallpapers,
  and fonts across multiple platforms and applications.
  It provides a unified configuration interface that themes over 40
  applications using a single source of truth for aesthetic settings.

  ## 🛠️ Tech Stack

  - [Stylix homepage](https://nix-community.github.io/stylix/)
    ([Stylix @ GitHub](https://github.com/nix-community/stylix)).
  - [OpenMoji homepage](https://openmoji.org/)
    ([OpenMoji @ GitHub](https://github.com/hfg-gmuend/openmoji)).
  - [The Fira Project homepage](https://carrois.com/en/fira/).
  - [PT Serif @ Paratype](https://www.paratype.ru/catalog/font/pt/pt-serif).
  - [Merriweather @ GitHub](https://github.com/SorkinType/Merriweather).
  - [Geist homepage](https://vercel.com/font).

  ## 📝 Documentation

  ### 🎨 Stylix

  - [stylix.fonts](https://nix-community.github.io/stylix/options/platforms/nixos.html#stylixfontsemojiname).

  ## 🙇 Acknowledgements

  - [Fonts @ Official NixOS Wiki](https://wiki.nixos.org/wiki/Fonts).
  - [Theming @ vlaci's nix knowledge base](https://vlaci.github.io/nix.org/posts/theming).
  - [What Fonts Go With Fira Sans? @ bonfx](https://bonfx.com/what-fonts-go-with-fira-sans/).
*/
{
  config,
  lib,
  pkgs,
  ...
}:
let
  inherit (lib.modules) mkDefault mkIf;
  inherit (lib.options) mkEnableOption mkOption;
  inherit (lib.types) enum;

  cfg = config.biapy.stylix.fonts;

  fonts = {
    DejaVu = {
      serif = {
        name = "DejaVu Serif";
        package = pkgs.dejavu_fonts;
      };
      sansSerif = {
        name = "DejaVu Sans";
        package = pkgs.dejavu_fonts;
      };
    };
    Fira = {
      serif = {
        name = "PT Serif";
        package = pkgs.paratype-pt-serif;
      };
      # serif = {
      #   name = "Merriweather";
      #   packgage = pkgs.merriweather;
      # }
      sansSerif = {
        name = "Fira Sans";
        package = pkgs.fira-sans;
      };
    };
    Geist = {
      serif = {
        name = "Geist Serif";
        package = pkgs.geist-font;
      };
      sansSerif = {
        name = "Geist";
        package = pkgs.geist-font;
      };
    };
    Liberation = {
      serif = {
        name = "Liberation Serif";
        package = pkgs.liberation_ttf;
      };
      sansSerif = {
        name = "Liberation Sans";
        package = pkgs.liberation_ttf;
      };
    };
    Noto = {
      serif = {
        name = "Noto Serif";
        package = pkgs.noto-fonts;
      };
      sansSerif = {
        name = "Noto Sans";
        package = pkgs.noto-fonts;
      };
    };
    SourcePro = {
      serif = {
        name = "Source Serif Pro";
        package = pkgs.source-serif-pro;
      };
      sansSerif = {
        name = "Source Sans Pro";
        package = pkgs.source-sans-pro;
      };
    };
    Roboto = {
      serif = {
        name = "Roboto Serif";
        package = pkgs.roboto;
      };
      sansSerif = {
        name = "Roboto";
        package = pkgs.roboto-serif;
      };
    };
  };

  monospaceFonts = {
    DejaVu = {
      name = "DejaVuSansM Nerd Font";
      package = pkgs.nerd-fonts.dejavu-sans-mono;
    };
    Fira = {
      name = "FiraCode Nerd Font";
      package = pkgs.nerd-fonts.fira-code;
    };
    Geist = {
      name = "GeistMono NF";
      package = pkgs.nerd-fonts.geist-mono;
    };
    Liberation = {
      name = "LiterationMono Nerd Font";
      package = pkgs.nerd-fonts.liberation;
    };
    Noto = {
      name = "NotoSans NF";
      package = pkgs.nerd-fonts.noto;
    };
    SourcePro = {
      name = "SauceCodePro NF";
      package = pkgs.nerd-fonts.sauce-code-pro;
    };
    Roboto = {
      name = "RobotoMono Nerd Font";
      package = pkgs.nerd-fonts.roboto-mono;
    };
  };

  emojiFonts = {
    noto = {
      name = "Noto Color Emoji";
      package = pkgs.noto-fonts-color-emoji;
    };
    openmoji = {
      package = pkgs.openmoji-color;
      name = "OpenMoji Color";
    };
    twemoji = {
      package = pkgs.twemoji-color-font;
      name = "Twitter Color Emoji SVGinOT";
    };
  };
in
{
  options.biapy.stylix.fonts = {
    enable = mkEnableOption "stylix fonts";

    family = mkOption {
      type = enum (builtins.attrNames fonts);
      default = "Noto";
      description = "Font family to usee.";
    };

    monospace = mkOption {
      type = enum (builtins.attrNames monospaceFonts);
      default = cfg.family;
      description = "Monospace NerdFont family to use.";
    };

    emoji = mkOption {
      type = enum (builtins.attrNames emojiFonts);
      default = "noto";
      description = "Emoji font to use with stylix.";
    };
  };

  config = mkIf cfg.enable {
    fonts.fontconfig.enable = mkDefault true;

    stylix = {
      enable = mkDefault true;

      fonts = {
        serif = mkDefault fonts.${cfg.family}.serif;
        sansSerif = mkDefault fonts.${cfg.family}.sansSerif;

        monospace = mkDefault monospaceFonts.${cfg.monospace};

        emoji = mkDefault emojiFonts.${cfg.emoji};
      };
    };
  };
}
