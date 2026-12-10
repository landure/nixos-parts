/**
  # home.biapy.skills.wshobson-agents tests

  - [Testing Modules @ Nix-Book](https://ekala-project.github.io/nix-book/ch09-08-testing-modules.html).
*/
{ inputs, ... }:
{
  perSystem =
    { pkgs, ... }:
    {
      checks."home.biapy.skills.wshobson-agents" = pkgs.testers.runNixOSTest {
        name = "home.biapy.skills.wshobson-agents";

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
                  ../../../../home/_biapy/skills/wshobson-agents.nix
                ];
                biapy = {
                  ai.skills.enable = true;
                  skills.wshobson-agents.enable = true;
                };
              };
            }
          ];
        };

        testScript = ''
          machine.wait_for_unit("default.target")

          # The default skills are installed in ~/.agents/skills
          machine.succeed("su -- testbed -c 'test -e ~/.agents/skills/bash-defensive-patterns/SKILL.md'")
          machine.succeed("su -- testbed -c 'test -e ~/.agents/skills/shellcheck-configuration/SKILL.md'")

          # A non-default skill is not installed
          machine.fail("su -- testbed -c 'test -e ~/.agents/skills/fastapi-templates/SKILL.md'")
        '';
      };
    };
}
