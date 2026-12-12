/**
  # nixos.biapy.security.sudo tests
*/
_: {
  perSystem =
    { pkgs, ... }:
    {
      checks."biapy.security.sudo" = pkgs.testers.runNixOSTest {
        name = "biapy.security.sudo";

        nodes.machine =
          { lib, ... }:
          {
            imports = [
              ../../../../nixos/_biapy/security/sudo.nix
            ];

            options.home-manager.users = lib.mkOption {
              type = lib.types.attrsOf lib.types.anything;
              default = { };
            };

            config.biapy.security.sudo.enable = true;
          };

        testScript = ''
          machine.wait_for_unit("default.target")

          machine.succeed("test -e /run/wrappers/bin/sudo")
        '';
      };
    };
}
