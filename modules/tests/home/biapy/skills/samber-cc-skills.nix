/**
  # home.biapy.skills.samber-cc-skills tests

  - [Testing Modules @ Nix-Book](https://ekala-project.github.io/nix-book/ch09-08-testing-modules.html).
*/
{ inputs, ... }:
{
  perSystem =
    { pkgs, ... }:
    {
      checks."home.biapy.skills.samber-cc-skills" = pkgs.testers.runNixOSTest {
        name = "home.biapy.skills.samber-cc-skills";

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
                  ../../../../home/_biapy/skills/samber-cc-skills.nix
                ];
                biapy = {
                  ai.skills.enable = true;
                  skills.samber-cc-skills = {
                    enable = true;
                    skills = [
                      "chrome-extension"
                      "conventional-git"
                    ];
                  };
                };
              };
            }
          ];
        };

        testScript = ''
          machine.wait_for_unit("default.target")

          # Selected skills are installed in ~/.agents/skills
          machine.succeed("su -- testbed -c 'test -e ~/.agents/skills/chrome-extension/SKILL.md'")
          machine.succeed("su -- testbed -c 'test -e ~/.agents/skills/conventional-git/SKILL.md'")

          # A non-selected skill is not installed
          machine.fail("su -- testbed -c 'test -e ~/.agents/skills/promql-cli/SKILL.md'")

          # Skill assets are installed alongside SKILL.md
          machine.succeed("su -- testbed -c 'test -e ~/.agents/skills/chrome-extension/references'")
        '';
      };
    };
}
