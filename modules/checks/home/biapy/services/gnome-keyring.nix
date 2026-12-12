/**
  # home.biapy.services.gnome-keyring tests
*/
{ inputs, ... }:
{
  perSystem =
    { pkgs, ... }:
    {
      checks."biapy.services.gnome-keyring" = pkgs.testers.runNixOSTest {
        name = "biapy.services.gnome-keyring";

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
                  ../../../../home/_biapy/services/gnome-keyring.nix
                ];
                biapy.services.gnome-keyring.enable = true;
              };
            }
          ];
        };

        testScript = ''
          machine.wait_for_unit("default.target")

          machine.succeed("su -- testbed -c 'ls ~/.config/systemd/user/*gnome-keyring*'")
        '';
      };
    };
}
