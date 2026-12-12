/**
  # home.biapy.programs.firefox tests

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
      checks."home.biapy.programs.firefox" = pkgs.testers.runNixOSTest {
        name = "home.biapy.programs.firefox";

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
                  ../../../../home/_biapy/programs/firefox.nix
                  inputs.stylix.homeModules.stylix
                ];
                stylix = {
                  enable = true;
                  # shortcut: overlays disabled manually because the standalone HM
                  # stylix module does not auto-disable them with useGlobalPkgs;
                  # switch to the NixOS stylix integration when this test needs it.
                  overlays.enable = false;
                  base16Scheme = "${pkgs.base16-schemes}/share/themes/catppuccin-latte.yaml";
                };
                biapy.programs.firefox.enable = true;
              };
            }
          ];
        };

        testScript = ''
          machine.succeed("su -- testbed -c 'which browsh'")
        '';
      };
    };
}
