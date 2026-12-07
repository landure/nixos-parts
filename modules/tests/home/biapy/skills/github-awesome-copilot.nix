/**
  # home.biapy.skills.github-awesome-copilot tests

  - [NixOS VM tests @ Official NixOS Wiki](https://wiki.nixos.org/wiki/NixOS_VM_tests).
  - [Testing Modules @ Nix-Book](https://ekala-project.github.io/nix-book/ch09-08-testing-modules.html).
*/
{ inputs, ... }:
{
  perSystem =
    { pkgs, ... }:
    {
      checks."home.biapy.skills.github-awesome-copilot" = pkgs.testers.runNixOSTest {
        name = "home.biapy.skills.github-awesome-copilot";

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
              home-manager.users.testbed = _: {
                imports = [
                  ../../../../home/_biapy/ai/skills.nix
                  ../../../../home/_biapy/skills/github-awesome-copilot.nix
                ];

                biapy = {
                  ai.skills.enable = true;
                  skills.github-awesome-copilot.enable = true;
                };
              };
            }
          ];
        };

        testScript = ''
          machine.wait_for_unit("default.target")
          machine.succeed("su -- testbed -c 'test -e ~/.agents/skills/git-commit/SKILL.md'")
          machine.succeed("su -- testbed -c 'test -e ~/.agents/skills/commit-message-storyteller/SKILL.md'")
          machine.succeed("su -- testbed -c '! test -e ~/.agents/skills/create-readme'")
        '';
      };
    };
}
