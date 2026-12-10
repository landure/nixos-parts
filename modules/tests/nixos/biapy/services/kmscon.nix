/**
  # nixos.biapy.services.kmscon tests
*/
_: {
  perSystem =
    { pkgs, ... }:
    {
      checks."biapy.services.kmscon" = pkgs.testers.runNixOSTest {
        name = "biapy.services.kmscon";

        nodes.machine = _: {
          imports = [
            ../../../../nixos/_biapy/services/kmscon.nix
          ];

          config = {
            hardware.facter.detected.graphics.enable = false;
            biapy.services.kmscon.enable = true;
          };
        };

        testScript = ''
          machine.wait_for_unit("default.target")

          machine.succeed("systemctl cat kmsconvt@tty1.service >/dev/null")
        '';
      };
    };
}
