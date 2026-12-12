/**
  # home.biapy.user.language tests
*/
{ inputs, ... }:
{
  perSystem =
    { pkgs, ... }:
    {
      checks."home.biapy.user.language" = pkgs.testers.runNixOSTest {
        name = "home.biapy.user.language";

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
                  ../../../../home/_biapy/user/country.nix
                  ../../../../home/_biapy/user/language.nix
                ];
                biapy.user.language = "english";
              };
            }
          ];
        };

        testScript = ''
          machine.wait_for_unit("default.target")

          machine.succeed("su -- testbed -c 'grep -q \"LANG=\" /etc/profiles/per-user/testbed/etc/profile.d/hm-session-vars.sh'")
          machine.succeed("su -- testbed -c 'grep -q \"en_US.UTF-8\" /etc/profiles/per-user/testbed/etc/profile.d/hm-session-vars.sh'")
        '';
      };
    };
}
