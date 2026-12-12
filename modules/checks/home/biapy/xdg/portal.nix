/**
  # home.biapy.desktop.xdg.portal tests

  - [Testing Modules @ Nix-Book](https://ekala-project.github.io/nix-book/ch09-08-testing-modules.html).
*/
{ inputs, ... }:
{
  perSystem =
    { pkgs, ... }:
    {
      checks."home.biapy.xdg.portal" = pkgs.testers.runNixOSTest {
        name = "home.biapy.xdg.portal";

        nodes.machine = _: {
          imports = [
            inputs.home-manager.nixosModules.home-manager
            {
              environment.pathsToLink = [
                "/share/applications"
                "/share/xdg-desktop-portal"
              ];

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
                  ../../../../home/_biapy/xdg/portal.nix
                ];
                biapy.desktop.xdg.portal.enable = true;
              };
            }
          ];
        };

        testScript = ''
          machine.wait_for_unit("default.target")

          # XDG portal config is generated
          machine.succeed("su -- testbed -c 'test -e ~/.config/xdg-desktop-portal'")
          machine.succeed("su -- testbed -c 'ls ~/.config/xdg-desktop-portal/*.conf'")
        '';
      };
    };
}
