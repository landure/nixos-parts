/**
  # home.biapy.dev.git tests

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
      checks."home.biapy.dev.git" = pkgs.testers.runNixOSTest {
        name = "home.biapy.dev.git";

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
                  ../../../../home/_biapy/ai/skills.nix
                  ../../../../home/_biapy/dev/git.nix
                  ../../../../home/_biapy/programs/bat.nix
                  ../../../../home/_biapy/programs/diffnav.nix
                  ../../../../home/_biapy/programs/fzf.nix
                  ../../../../home/_biapy/programs/gh.nix
                  ../../../../home/_biapy/programs/git-utils.nix
                  ../../../../home/_biapy/programs/git.nix
                  ../../../../home/_biapy/programs/gitalias.nix
                  ../../../../home/_biapy/programs/jujutsu.nix
                  ../../../../home/_biapy/programs/lazygit.nix
                ];
                biapy.dev.git.enable = true;
              };
            }
          ];
        };

        testScript = ''
          machine.succeed("su -- testbed -c 'which git'")
          machine.succeed("su -- testbed -c 'which ghgrab'")
          machine.succeed("su -- testbed -c 'which glab'")
          machine.succeed("su -- testbed -c 'which gitfold'")
          machine.succeed("su -- testbed -c 'which onefetch'")
        '';
      };
    };
}
