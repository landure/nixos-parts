/**
  # home.biapy.programs.micro tests

  ## 🙇 Acknowledgements

  - [NixOS VM tests @ Official NixOS Wiki](https://wiki.nixos.org/wiki/NixOS_VM_tests).
  - [Testing Modules @ Nix-Book](https://ekala-project.github.io/nix-book/ch09-08-testing-modules.html).
*/
{
  inputs,
  ...
}:
{
  perSystem =
    { pkgs, ... }:
    {
      checks."home.biapy.programs.micro" = pkgs.testers.runNixOSTest {
        name = "home.biapy.programs.micro";

        nodes.machine =
          { lib, ... }:
          {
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
                    ../../../../home/_biapy/programs/micro.nix
                    {
                      options.biapy.console.text-editors.default = lib.options.mkOption {
                        type = lib.types.nullOr lib.types.str;
                        default = "micro";
                      };
                    }
                  ];
                  biapy.programs.micro.enable = true;
                };
              }
            ];
          };

        testScript = ''
          machine.succeed("su -- testbed -c 'which micro'")
        '';
      };
    };
}
