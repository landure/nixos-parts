/**
  # nixos.biapy.services.dbus tests
*/
_: {
  perSystem =
    { pkgs, ... }:
    {
      checks."biapy.services.dbus" = pkgs.testers.runNixOSTest {
        name = "biapy.services.dbus";

        nodes.machine = _: {
          imports = [
            ../../../../nixos/_biapy/services/dbus.nix
          ];

          biapy.services.dbus.enable = true;
        };

        testScript = ''
          machine.wait_for_unit("default.target")

          machine.succeed("systemctl cat dbus.service >/dev/null")
        '';
      };
    };
}
