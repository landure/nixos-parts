/**
  # home.biapy.services.flameshot tests
*/
{ inputs, ... }:
{
  perSystem =
    { pkgs, ... }:
    {
      checks."biapy.services.flameshot" = pkgs.testers.runNixOSTest {
        name = "biapy.services.flameshot";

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
              home-manager.users.testbed =
                { lib, ... }:
                {
                  imports = [
                    ../../../../home/_biapy/services/flameshot.nix
                  ];

                  options.biapy.desktop.xdg.portal.enable = lib.mkEnableOption "XDG portal";

                  config.biapy.services.flameshot.enable = true;
                };
            }
          ];
        };

        testScript = ''
          machine.wait_for_unit("default.target")

          machine.succeed("su -- testbed -c 'test -e ~/.config/flameshot/flameshot.ini'")
        '';
      };
    };
}
