/**
  # home.biapy.desktop.terminalEmulators tests

  ## 🙇 Acknowledgements

  - [NixOS VM tests @ Official NixOS Wiki](https://wiki.nixos.org/wiki/NixOS_VM_tests).
  - [Testing Modules @ Nix-Book](https://ekala-project.github.io/nix-book/ch09-08-testing-modules.html).
*/
{ inputs, ... }:
{
  perSystem =
    { pkgs, ... }:
    {
      checks."home.biapy.desktop.terminalEmulators" = pkgs.testers.runNixOSTest {
        name = "home.biapy.desktop.terminalEmulators";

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
                  ../../../../home/_biapy/desktop/terminalEmulators.nix
                  ../../../../home/_biapy/programs/foot.nix
                  ../../../../home/_biapy/programs/ghostty.nix
                ];

                biapy.desktop.terminalEmulators.enable = true;
              };
            }
          ];
        };

        testScript = ''
          machine.wait_for_unit("home-manager-testbed.service")
          machine.succeed("test true")
        '';
      };
    };
}
