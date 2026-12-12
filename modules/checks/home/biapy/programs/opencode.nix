/**
  # home.biapy.programs.opencode tests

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
      checks."home.biapy.programs.opencode" = pkgs.testers.runNixOSTest {
        name = "home.biapy.programs.opencode";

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
                  ../../../../home/_biapy/programs/opencode.nix
                  ../../../../home/_biapy/ai/skills.nix
                  ../../../../home/_biapy/programs/abtop.nix
                  ../../../../home/_biapy/programs/ddgr.nix
                ];
                biapy.programs.opencode.enable = true;
              };
            }
          ];
        };

        testScript = ''
          machine.succeed("su -- testbed -c 'which abtop'")

          # Aliases resolve to the executable basename, not a store path.
          machine.succeed("su -- testbed -c \"bash -ic 'alias opencode' | grep -qv /nix/store\"")
          machine.succeed("su -- testbed -c \"bash -ic 'alias oc' | grep -qv /nix/store\"")
        '';
      };
    };
}
