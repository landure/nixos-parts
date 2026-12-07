/**
  # home.biapy.services.handy tests

  - [Testing Modules @ Nix-Book](https://ekala-project.github.io/nix-book/ch09-08-testing-modules.html).
  - [Integration testing with NixOS virtual machines @ nix.dev](https://nix.dev/tutorials/nixos/integration-testing-using-virtual-machines.html).
*/
{ inputs, ... }:
{
  perSystem =
    { pkgs, ... }:
    {
      checks."home.biapy.services.handy" = pkgs.testers.runNixOSTest {
        name = "home.biapy.services.handy";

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
                  ../../../../home/_biapy/services/handy.nix
                ];
                biapy.services.handy.enable = true;
              };
            }
          ];
        };

        testScript = ''
          machine.wait_for_unit("default.target")
          machine.succeed("su -- testbed -c 'which handy'")
          # The test VM has no user D-Bus session, so assert on the unit file
          # Home Manager generates rather than on a live `systemctl --user`.
          machine.succeed("su -- testbed -c 'test -f ~/.config/systemd/user/handy.service'")
          machine.succeed("su -- testbed -c 'grep -q \"ExecStart=\" ~/.config/systemd/user/handy.service'")
        '';
      };
    };
}
