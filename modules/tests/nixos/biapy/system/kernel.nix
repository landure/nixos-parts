/**
  # nixos.biapy.system.kernel tests
*/
_: {
  perSystem =
    { pkgs, ... }:
    {
      checks."biapy.system.kernel" = pkgs.testers.runNixOSTest {
        name = "biapy.system.kernel";

        nodes.machine = _: {
          imports = [
            ../../../../nixos/_biapy/system/kernel.nix
          ];

          biapy.system.kernel = {
            enable = true;
            build = "default";
          };
        };

        testScript = ''
          machine.wait_for_unit("default.target")
          machine.succeed("uname -r")
        '';
      };
    };
}
