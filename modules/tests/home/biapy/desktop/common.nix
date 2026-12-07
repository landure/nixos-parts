/**
  # home.biapy.desktop.common tests

  ## 🙇 Acknowledgements

  - [NixOS VM tests @ Official NixOS Wiki](https://wiki.nixos.org/wiki/NixOS_VM_tests).
  - [Testing Modules @ Nix-Book](https://ekala-project.github.io/nix-book/ch09-08-testing-modules.html).
*/
{ inputs, ... }:
{
  perSystem =
    { pkgs, ... }:
    {
      checks."home.biapy.desktop.common" = pkgs.testers.runNixOSTest {
        name = "home.biapy.desktop.common";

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
                  ../../../../home/_biapy/desktop/common.nix
                ];

                biapy.desktop.common.enable = true;
              };
            }
          ];
        };

        testScript = ''
          machine.wait_for_unit("home-manager-testbed.service")

          # user "tray" target is created
          machine.succeed("test -f /home/testbed/.config/systemd/user/tray.target")
          machine.succeed("grep -q 'Description=Home Manager System Tray' /home/testbed/.config/systemd/user/tray.target")
          machine.succeed("grep -q 'Requires=graphical-session-pre.target' /home/testbed/.config/systemd/user/tray.target")
        '';
      };
    };
}
