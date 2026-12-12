/**
  # nixos.biapy.system.autoUpgrade tests
*/
_: {
  perSystem =
    { pkgs, ... }:
    {
      checks."biapy.system.autoUpgrade" = pkgs.testers.runNixOSTest {
        name = "biapy.system.autoUpgrade";

        nodes.machine = _: {
          imports = [
            ../../../../nixos/_biapy/system/autoUpgrade.nix
          ];

          biapy.system.autoUpgrade.enable = true;
        };

        testScript = ''
          machine.wait_for_unit("default.target")

          machine.succeed("systemctl cat nixos-upgrade.timer >/dev/null")
        '';
      };
    };
}
