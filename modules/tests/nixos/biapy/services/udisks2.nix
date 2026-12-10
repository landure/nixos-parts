/**
  # nixos.biapy.services.udisks2 tests
*/
_: {
  perSystem =
    { pkgs, ... }:
    {
      checks."biapy.services.udisks2" = pkgs.testers.runNixOSTest {
        name = "biapy.services.udisks2";

        nodes.machine = _: {
          imports = [
            ../../../../nixos/_biapy/services/udisks2.nix
          ];

          biapy.services.udisks2.enable = true;
        };

        testScript = ''
          machine.wait_for_unit("default.target")

          machine.succeed("systemctl cat udisks2.service >/dev/null")
          machine.succeed("which fmount")
        '';
      };
    };
}
