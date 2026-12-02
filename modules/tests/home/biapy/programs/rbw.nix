{ inputs, ... }:
{
  perSystem =
    { pkgs, ... }:
    {
      checks."home.biapy.programs.rbw" = pkgs.testers.runNixOSTest {
        name = "home.biapy.programs.rbw";

        nodes.machine = _: {
          imports = [
            inputs.home-manager.nixosModules.home-manager
            inputs.sops-nix.nixosModules.sops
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
              home-manager.users.testbed = _: {
                imports = [
                  inputs.sops-nix.homeManagerModules.sops
                  ../../../../home/_biapy/programs/rbw.nix
                  ../../../../home/_biapy/user/identity.nix
                ];

                biapy.programs.rbw.enable = true;
                biapy.user.identity = {
                  firstname = "John";
                  lastname = "Doe";
                  email = "john@example.com";
                  fullname = "John DOE";
                };
              };
            }
          ];
        };

        testScript = ''
          machine.wait_for_unit("default.target")
          machine.succeed("su -- testbed -c 'which rbw'")
          machine.succeed("test -e /home/testbed/.config/rbw/config.json")
          machine.succeed("grep -q john@example.com /home/testbed/.config/rbw/config.json")
          machine.succeed("grep -q 'https://vaultwarden.biapy.fr/' /home/testbed/.config/rbw/config.json")
        '';
      };
    };
}
