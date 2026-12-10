/**
  # nixos.biapy.system.cache tests
*/
_: {
  perSystem =
    { pkgs, ... }:
    {
      checks."biapy.system.cache" = pkgs.testers.runNixOSTest {
        name = "biapy.system.cache";

        nodes.machine = _: {
          imports = [
            ../../../../nixos/_biapy/system/cache.nix
          ];

          biapy.system.cache.enable = true;
        };

        testScript = ''
          machine.wait_for_unit("default.target")

          machine.succeed("grep -q 'nix-community.cachix.org' /etc/nix/nix.conf")
          machine.succeed("grep -q 'cache.flox.dev' /etc/nix/nix.conf")
        '';
      };
    };
}
