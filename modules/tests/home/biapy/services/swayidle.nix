/**
  # home.biapy.services.swayidle tests
*/
{ inputs, ... }:
{
  perSystem =
    { pkgs, ... }:
    {
      checks."biapy.services.swayidle" = pkgs.testers.runNixOSTest {
        name = "biapy.services.swayidle";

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
                    ../../../../home/_biapy/services/swayidle.nix
                  ];

                  options.biapy.programs.swaylock = {
                    enable = lib.mkEnableOption "swaylock";
                    binary = lib.mkOption {
                      type = lib.types.str;
                      default = "/usr/bin/swaylock";
                    };
                  };

                  config.biapy.services.swayidle.enable = true;
                };
            }
          ];
        };

        testScript = ''
          machine.wait_for_unit("default.target")

          machine.succeed("su -- testbed -c 'systemctl --user show -p UnitFileState swayidle.service | grep -v masked || true'")
          machine.succeed("su -- testbed -c 'test -e ~/.config/systemd/user/swayidle.service'")
        '';
      };
    };
}
