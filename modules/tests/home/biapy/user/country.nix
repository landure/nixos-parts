{ inputs, lib, ... }:
let
  mkCountryNode = country: _: {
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
          _:
          {
            imports = [
              ../../../../home/_biapy/user/country.nix
              ../../../../home/_biapy/user/language.nix
            ];
          }
          // lib.optionalAttrs (country != null) {
            biapy.user.country = country;
          };
      }
    ];
  };

  mkCountryCheck =
    pkgs: checkName: country:
    pkgs.testers.runNixOSTest {
      name = checkName;

      nodes.machine = mkCountryNode country;

      testScript = ''
        machine.wait_for_unit("default.target")
      '';
    };
in
{
  perSystem =
    { pkgs, ... }:
    {
      checks = {
        "home.biapy.user.country.null" = mkCountryCheck pkgs "home.biapy.user.country.null" null;
        "home.biapy.user.country.FR" = mkCountryCheck pkgs "home.biapy.user.country.FR" "FR";
        "home.biapy.user.country.FRA" = mkCountryCheck pkgs "home.biapy.user.country.FRA" "FRA";
        "home.biapy.user.country.France" = mkCountryCheck pkgs "home.biapy.user.country.France" "France";
      };
    };
}
