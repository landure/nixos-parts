/**
  # home.biapy.desktop.graphics tests

  ## 🙇 Acknowledgements

  - [NixOS VM tests @ Official NixOS Wiki](https://wiki.nixos.org/wiki/NixOS_VM_tests).
  - [Testing Modules @ Nix-Book](https://ekala-project.github.io/nix-book/ch09-08-testing-modules.html).
*/
{ inputs, ... }:
{
  perSystem =
    { pkgs, ... }:
    {
      checks."home.biapy.desktop.graphics" = pkgs.testers.runNixOSTest {
        name = "home.biapy.desktop.graphics";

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
                    ../../../../home/_biapy/desktop/graphics.nix
                  ];

                  options.biapy.services.flameshot.enable = lib.mkEnableOption "flameshot";

                  config.biapy.desktop.graphics.enable = true;
                };
              }
            ];
          };

        testScript = ''
          machine.wait_for_unit("home-manager-testbed.service")
          machine.succeed("test true")
        '';
      };
    };
}
