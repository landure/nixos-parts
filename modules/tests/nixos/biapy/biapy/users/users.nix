/**
  # nixos.biapy.users tests
*/
_: {
  perSystem =
    { pkgs, ... }:
    {
      checks."biapy.users" = pkgs.testers.runNixOSTest {
        name = "biapy.users";

        nodes.machine =
          { config, ... }:
          {
            imports = [
              ../../../../../nixos/_biapy_users/users.nix
            ];

            biapy.users.users.testbed = {
              identity = {
                firstname = "Test";
                lastname = "User";
                email = "test@example.com";
              };
            };

            users.users.testbed = {
              isNormalUser = true;
              uid = 1000;
              group = "users";
            };

            environment.etc."biapy-user-description".text = config.users.users.testbed.description;
          };

        testScript = ''
          machine.wait_for_unit("default.target")
          machine.succeed("grep -F 'Test USER,,,,' /etc/biapy-user-description")
          machine.succeed("grep -F 'test@example.com' /etc/biapy-user-description")
        '';
      };
    };
}
