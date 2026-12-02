{ inputs, ... }:
{
  perSystem =
    { pkgs, ... }:
    {
      checks."home.biapy.user.identity" = pkgs.testers.runNixOSTest {
        name = "home.biapy.user.identity";

        nodes.machine = _: {
          imports = [
            inputs.home-manager.nixosModules.home-manager
            inputs.sops-nix.nixosModules.sops
            ../../../../nixos/_biapy_users/users.nix
            {
              users.users.testbed = {
                isNormalUser = true;
              };

              biapy.users.users.testbed = {
                identity = {
                  firstname = "John";
                  lastname = "Doe";
                  email = "john@example.com";
                  fullname = "John DOE";
                };
              };

              home-manager = {
                useGlobalPkgs = true;
                useUserPackages = true;
                extraSpecialArgs = {
                  inherit inputs;
                };

                users.testbed = {
                  home.stateVersion = "26.05";
                };
              };
            }
            {
              home-manager.users.testbed = _: {
                imports = [
                  inputs.sops-nix.homeManagerModules.sops
                  ../../../../home/_biapy/user/identity.nix
                ];

                programs.git.enable = true;
              };
            }
          ];
        };

        testScript = ''
          machine.wait_for_unit("default.target")
          machine.succeed("test -e /home/testbed/.config/git/config")
          machine.succeed("grep -q 'John DOE' /home/testbed/.config/git/config")
          machine.succeed("grep -q 'john@example.com' /home/testbed/.config/git/config")
        '';
      };
    };
}
