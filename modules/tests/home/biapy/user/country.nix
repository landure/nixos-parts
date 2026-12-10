/**
  # home.biapy.user.country tests
*/
{ inputs, ... }:
{
  perSystem =
    { pkgs, ... }:
    {
      checks."home.biapy.user.country" = pkgs.testers.runNixOSTest {
        name = "home.biapy.user.country";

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
                { config, ... }:
                {
                  imports = [
                    ../../../../home/_biapy/user/country.nix
                  ];
                  biapy.user.country = "FR";
                  home.file."country-locale".text = config.biapy.user.country.locale;
                };
            }
          ];
        };

        testScript = ''
          machine.wait_for_unit("default.target")

          machine.succeed("su -- testbed -c 'grep -F \"fr_FR.UTF-8\" ~/country-locale'")
        '';
      };
    };
}
