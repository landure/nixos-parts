/**
  # nixos.biapy.services.displayManager.ly tests
*/
_: {
  perSystem =
    { pkgs, ... }:
    {
      checks."biapy.services.displayManager-ly" = pkgs.testers.runNixOSTest {
        name = "biapy.services.displayManager-ly";

        nodes.machine =
          { lib, ... }:
          {
            imports = [
              ../../../../nixos/_biapy/services/displayManager-ly.nix
            ];

            options.biapy.hardware.backlight.enable = lib.mkEnableOption "backlight";

            config = {
              biapy.hardware.backlight.enable = false;
              biapy.services.displayManager.ly.enable = true;
            };
          };

        testScript = ''
          machine.wait_for_unit("default.target")

          machine.succeed("systemctl cat display-manager.service >/dev/null")
        '';
      };
    };
}
