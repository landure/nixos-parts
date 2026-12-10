/**
  # nixos.biapy.services.displayManager tests
*/
_: {
  perSystem =
    { pkgs, ... }:
    {
      checks."biapy.services.displayManager" = pkgs.testers.runNixOSTest {
        name = "biapy.services.displayManager";

        nodes.machine =
          { lib, ... }:
          {
            imports = [
              ../../../../nixos/_biapy/services/displayManager.nix
            ];

            options.biapy.services.displayManager = {
              ly.enable = lib.mkEnableOption "ly";
              regreet.enable = lib.mkEnableOption "regreet";
              tuigreet.enable = lib.mkEnableOption "tuigreet";
            };

            config.biapy.services.displayManager = {
              enable = true;
              type = "lemurs";
            };
          };

        testScript = ''
          machine.wait_for_unit("default.target")

          machine.succeed("systemctl cat display-manager.service >/dev/null")
        '';
      };
    };
}
