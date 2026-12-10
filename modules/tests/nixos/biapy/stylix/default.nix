/**
  # nixos.biapy.stylix tests
*/
_: {
  perSystem =
    { pkgs, ... }:
    {
      checks."biapy.stylix" = pkgs.testers.runNixOSTest {
        name = "biapy.stylix";

        nodes.machine =
          { config, lib, ... }:
          {
            imports = [
              ../../../../nixos/_biapy/stylix/default.nix
              ../../../../nixos/_biapy/stylix/fonts.nix
              ../../../../nixos/_biapy/stylix/icons.nix
            ];

            options.stylix = {
              enable = lib.mkEnableOption "stylix";
              base16Scheme = lib.mkOption { default = ""; };
              fonts = {
                serif = lib.mkOption { default = { }; };
                sansSerif = lib.mkOption { default = { }; };
                monospace = lib.mkOption { default = { }; };
                emoji = lib.mkOption { default = { }; };
              };
              icons = {
                enable = lib.mkEnableOption "stylix icons";
                package = lib.mkOption { default = null; };
                dark = lib.mkOption { default = ""; };
                light = lib.mkOption { default = ""; };
              };
            };

            config = {
              biapy.stylix.enable = true;
              environment.etc."stylix-scheme".text = toString config.stylix.base16Scheme;
            };
          };

        testScript = ''
          machine.wait_for_unit("default.target")
          machine.succeed("which tinty")
          machine.succeed("grep -q 'catppuccin-mocha' /etc/stylix-scheme")
        '';
      };
    };
}
