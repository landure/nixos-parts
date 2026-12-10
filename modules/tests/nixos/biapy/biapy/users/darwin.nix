/**
  # nixos.biapy.users.darwin tests
*/
_: {
  perSystem =
    { pkgs, ... }:
    {
      checks."biapy.users.darwin" = pkgs.testers.runNixOSTest {
        name = "biapy.users.darwin";

        nodes.machine = _: {
          imports = [
            ../../../../../nixos/_biapy_users/users.nix
            ../../../../../nixos/_biapy_users/darwin.nix
          ];

          biapy.users.users.testbed = {
            identity = {
              firstname = "Test";
              lastname = "User";
              email = "test@example.com";
              fullname = "Test USER";
            };
          };

          users.users.testbed = {
            isNormalUser = true;
            uid = 1000;
            group = "users";
          };
        };

        testScript = ''
          machine.wait_for_unit("default.target")
          # Darwin-specific home is not applied on Linux
          machine.succeed("test \"$(getent passwd testbed | cut -d: -f6)\" = /home/testbed")
        '';
      };
    };
}
