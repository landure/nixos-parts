/**
  # nixos.biapy.stylix.icons tests
*/
_: {
  perSystem =
    { pkgs, ... }:
    {
      checks."biapy.stylix.icons" = pkgs.testers.runNixOSTest {
        name = "biapy.stylix.icons";

        nodes.machine =
          { config, lib, ... }:
          {
            imports = [
              ../../../../nixos/_biapy/stylix/icons.nix
            ];

            options.stylix.icons = {
              enable = lib.mkEnableOption "stylix icons";
              package = lib.mkOption { default = null; };
              dark = lib.mkOption { default = ""; };
              light = lib.mkOption { default = ""; };
            };

            config = {
              biapy.stylix.icons.enable = true;
              environment.etc."stylix-icon-theme".text = config.stylix.icons.dark;
            };
          };

        testScript = ''
          machine.wait_for_unit("default.target")
          machine.succeed("grep -F 'Papirus-Dark' /etc/stylix-icon-theme")
        '';
      };
    };
}
