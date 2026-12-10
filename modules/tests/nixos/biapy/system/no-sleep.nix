/**
  # nixos.biapy.system.no-sleep tests
*/
_: {
  perSystem =
    { pkgs, ... }:
    {
      checks."biapy.system.no-sleep" = pkgs.testers.runNixOSTest {
        name = "biapy.system.no-sleep";

        nodes.machine = _: {
          imports = [
            ../../../../nixos/_biapy/system/no-sleep.nix
          ];

          biapy.system.no-sleep.enable = true;
        };

        testScript = ''
          machine.wait_for_unit("default.target")

          machine.succeed("grep -q 'AllowSuspend=no' /etc/systemd/sleep.conf")
          machine.succeed("grep -q 'AllowHibernation=no' /etc/systemd/sleep.conf")
          machine.succeed("grep -q 'HandleSuspendKey=ignore' /etc/systemd/logind.conf")
        '';
      };
    };
}
