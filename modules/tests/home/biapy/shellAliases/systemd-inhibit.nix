/**
  # home.biapy.shellAliases.systemd-inhibit tests
*/
{ inputs, ... }:
{
  perSystem =
    { pkgs, ... }:
    {
      checks."biapy.shellAliases.systemd-inhibit" = pkgs.testers.runNixOSTest {
        name = "biapy.shellAliases.systemd-inhibit";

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
                    ../../../../home/_biapy/shellAliases/systemd-inhibit.nix
                  ];

                  biapy.shellAliases.systemd-inhibit.enable = true;
                  home.file."alias-block-sleep".text = config.home.shellAliases.block-sleep;
                };
            }
          ];
        };

        testScript = ''
          machine.wait_for_unit("default.target")

          machine.succeed("su -- testbed -c 'grep -q systemd-inhibit ~/alias-block-sleep'")
        '';
      };
    };
}
