/**
  # nixos.biapy.services.displayManager.tuigreet tests
*/
_: {
  perSystem =
    { pkgs, ... }:
    {
      checks."biapy.services.displayManager-tuigreet" = pkgs.testers.runNixOSTest {
        name = "biapy.services.displayManager-tuigreet";

        nodes.machine = _: {
          imports = [
            ../../../../nixos/_biapy/services/displayManager-tuigreet.nix
          ];

          biapy.services.displayManager.tuigreet.enable = true;
        };

        testScript = ''
          machine.wait_for_unit("default.target")

          machine.succeed("systemctl cat greetd.service >/dev/null")
        '';
      };
    };
}
