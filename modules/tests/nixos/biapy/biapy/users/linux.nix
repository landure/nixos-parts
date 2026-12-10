/**
  # nixos.biapy.users.linux tests
*/
_: {
  perSystem =
    { pkgs, ... }:
    {
      checks."biapy.users.linux" = pkgs.testers.runNixOSTest {
        name = "biapy.users.linux";

        nodes.machine = _: {
          imports = [
            ../../../../../nixos/_biapy_users/users.nix
            ../../../../../nixos/_biapy_users/linux.nix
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
            uid = 1000;
            group = "users";
          };
        };

        testScript = ''
          machine.wait_for_unit("default.target")
          machine.succeed("getent passwd testbed")
          machine.succeed("test -d /home/testbed")
        '';
      };
    };
}
