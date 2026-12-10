/**
  # home.biapy.user.identity tests
*/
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
            {
              users.users.testbed = {
                isNormalUser = true;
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
              home-manager.users.testbed = {
                imports = [
                  inputs.sops-nix.homeManagerModules.sops
                  ../../../../home/_biapy/user/identity.nix
                ];
                biapy.user.identity = {
                  firstname = "Test";
                  lastname = "User";
                  email = "test@example.com";
                  fullname = "Test User";
                };
                programs.git.enable = true;
              };
            }
          ];
        };

        testScript = ''
          machine.wait_for_unit("default.target")

          machine.succeed("su -- testbed -c 'git config --global user.name | grep -F \"Test User\"'")
          machine.succeed("su -- testbed -c 'git config --global user.email | grep -F \"test@example.com\"'")
        '';
      };
    };
}
