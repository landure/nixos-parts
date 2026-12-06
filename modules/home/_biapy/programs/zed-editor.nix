/**
  # Zed editor

  ## 🛠️ Tech Stack

  - [Zed homepage](https://zed.dev/)
    ([Zed @ GitHub](https://github.com/zed-industries/zed)).

  ### 🧩 Zed extensions

  - [PHP @ Zed documentation](https://zed.dev/docs/languages/php/).
    ([PHP Zed extension @ GitHub](https://github.com/zed-extensions/php)).
  - [psalm Zed Extension @ GitHub](https://github.com/sebcode/psalm-zed).
  - [PHPCS LSP for Zed Editor @ GitHub](https://github.com/GeneaLabs/zed-phpcs-lsp).
  - [PHPMD Language Server for Zed Editor @ GitHub](https://github.com/GeneaLabs/zed-phpmd-lsp).

  ## 📝 Documentation

  ### 🏠 Home Manager

  - [programs.zed @ Home Manager Documentation](https://nix-community.github.io/home-manager/options.xhtml#opt-programs.zed-editor.enable).
  - [programs.zed-editor @ NixOS reference](https://search.nixos.org/options?source=home_manager&query=programs.zed-editor.).

  ### 🎨 Stylix

  - [Zed @ Stylix](https://nix-community.github.io/stylix/options/modules/zed.html).

  ## 🙇 Acknowledgements

  - [Zed @ Official NixOS Wiki](https://wiki.nixos.org/w/index.php?title=Zed).
  - [Configuring Zed Editor with Nix: A Modern Development Setup @ Nohup](https://nohup.no/zed-editor/).
  - [Configurer votre éditeur Zed sur le bout des doigts @ Le blog de Seboss666 🇫🇷](https://blog.seboss666.info/2026/04/configurer-votre-editeur-zed-sur-le-bout-des-doigts/).
  - [Zed Editor Configuration Guide: Autosave, Prettier, Terminal Font, and Formatting Made Easy @ The idea shore](https://www.kevnu.com/en/posts/zed-editor-configuration-guide-autosave-prettier-terminal-font-and-formatting-made-easy).
*/
{
  config,
  lib,
  pkgs,
  ...
}:
let
  inherit (lib.meta) getExe;
  inherit (lib.modules) mkDefault mkIf;
  inherit (lib.options) mkEnableOption;

  cfg = config.biapy.programs.zed-editor;

in
{
  options = {
    biapy.programs.zed-editor.enable = mkEnableOption "Zed editor";
  };

  config = mkIf cfg.enable {
    home.shellAliases.zed = mkDefault (baseNameOf (getExe config.programs.zed-editor.package));

    programs.zed-editor = {
      enable = mkDefault true;

      enableMcpIntegration = mkDefault true;

      # Use unstable packages to benefits from newest features.
      package = pkgs.unstable.zed-editor;

      # A list of the extensions Zed should install on startup.
      # See https://github.com/zed-industries/extensions/tree/main/extensions
      extensions = [
        "git-firefly" # Git Syntax Highlighting
        "opentofu"
        "dockerfile"
        "docker-compose"
        "markdownlint"
        "marksman"
        "catppucin"
        "catppuccin-icons"
        "golangci-lint"
        "gosum"
        "go-snippets"
        "gotmpl"

        "ruff" # Python linter

        "toml"
      ];

      # Extra packages available to Zed.
      # extraPackages = [ ];

      # Whether to symlink the Zed's remote server binary to the expected location.
      # This allows remotely connecting to this system from a distant Zed client.
      # installRemoteServer = true;

      # Whether user keymaps (keymap.json) can be updated by zed.
      # mutableUserKeymaps = true;

      # Configuration written to Zed's keymap.json.
      userKeymaps = [
        #   {
        #     context = "Workspace";
        #     bindings = {
        #       ctrl-shift-t = "workspace::NewTerminal";
        #     };
        #   }

        # Rebind ctrl-r to history search in terminal
        {
          "context" = "Terminal";
          "bindings" = {
            ctrl-r = [
              "terminal::SendKeystroke"
              "ctrl-r"
            ];
          };
        }
      ];

      # Whether user settings (settings.json) can be updated by zed.
      # mutableUserSettings = true;

      # Configuration written to Zed's settings.json.
      userSettings = {
        agent = {
          default_model = {
            provider = mkDefault "copilot_chat";
            model = mkDefault "claude-sonnet-4";
          };
          model_parameters = mkDefault [ ];
        };

        buffer_font_size = mkDefault 12.0;

        format_on_save = mkDefault "on";

        #   features = {
        #     copilot = false;
        #   };

        # Disable telemetry
        telemetry = {
          diagnostics = mkDefault false;
          metrics = mkDefault false;
        };

        tabs = {
          git_status = mkDefault true;
        };
        # confirm_quit = mkDefault true;

        edit_predictions = {
          disabled_globs = [
            ".env"
            ".env.local"
            "mise.local.toml"
          ];
        };

        current_line_highlight = mkDefault "all";
        terminal = {
          copy_on_select = mkDefault true;
        };

        #   vim_mode = false;
        #   ui_font_size = 16;
        #   buffer_font_size = 16;

        # Change panels position
        # notification_panel = {
        #   dock = "left";
        # };
        # chat_panel = {
        #   dock = "left";
        # };
        # outline_panel = {
        #   dock = "right";
        # };
        # project_panel = {
        #   dock = "right";
        # };

      };

      # Configuration written to Zed's tasks.json.
      # List of tasks that can be run from the command palette.
      # userTasks = [
      #   {
      #     label = "Format Code";
      #     command = "nix";
      #     args = [
      #       "fmt"
      #       "$ZED_WORKTREE_ROOT"
      #     ];
      #   }
      # ];

      # Each theme is written to $XDG_CONFIG_HOME/zed/themes/theme-name.json
      # where the name of each attribute is the theme-name
      # themes = {}
    };

  };
}
