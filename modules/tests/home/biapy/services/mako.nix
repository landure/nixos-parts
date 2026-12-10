/**
  # home.biapy.services.mako tests
*/
{ inputs, ... }:
{
  perSystem =
    { pkgs, ... }:
    {
      checks."biapy.services.mako" = pkgs.testers.runNixOSTest {
        name = "biapy.services.mako";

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
                  ../../../../home/_biapy/services/mako.nix
                ];
                biapy.services.mako.enable = true;
              };
            }
          ];
        };

        testScript = ''
          machine.wait_for_unit("default.target")

          machine.succeed("su -- testbed -c 'test -e ~/.config/mako/config'")
        '';
      };
    };
}
