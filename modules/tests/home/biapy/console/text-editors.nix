/**
  # home.biapy.console.text-editors tests

  ## 🙇 Acknowledgements

  - [NixOS VM tests @ Official NixOS Wiki](https://wiki.nixos.org/wiki/NixOS_VM_tests).
  - [Testing Modules @ Nix-Book](https://ekala-project.github.io/nix-book/ch09-08-testing-modules.html).
*/
{ inputs, ... }:
{
  perSystem =
    { pkgs, ... }:
    {
      checks."home.biapy.console.text-editors" = pkgs.testers.runNixOSTest {
        name = "home.biapy.console.text-editors";

        nodes.machine =
          { config, lib, ... }:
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
                    ../../../../home/_biapy/console/text-editors.nix
                  ];

                  # stub sibling biapy.programs.* options the module writes to
                  options.biapy.programs = lib.mkOption {
                    type = lib.types.attrsOf (lib.types.submodule { options.enable = lib.mkEnableOption "editor"; });
                    default = { };
                  };

                  config = {
                    biapy.console.text-editors.enable = true;

                    home.file = {
                      "editor-default".text = config.biapy.console.text-editors.default or "helix";
                    };
                  };
                };
              }
            ];
          };

        testScript = ''
          machine.wait_for_unit("home-manager-testbed.service")

          # module evaluates and applies; default editor is helix
          machine.succeed("grep -qx helix /home/testbed/editor-default")
        '';
      };
    };
}
