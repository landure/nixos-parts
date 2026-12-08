/**
  # home.biapy.skills.sickn33-agentic-awesome-skills tests
*/
{ inputs, ... }:
{
  perSystem =
    { pkgs, ... }:
    {
      checks."home.biapy.skills.sickn33-agentic-awesome-skills" = pkgs.testers.runNixOSTest {
        name = "home.biapy.skills.sickn33-agentic-awesome-skills";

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
                  ../../../../home/_biapy/skills/sickn33-agentic-awesome-skills.nix
                ];
                biapy = {
                  ai.skills.enable = true;
                  skills.sickn33-agentic-awesome-skills = {
                    enable = true;
                    skills = [
                      "bash-pro"
                      "bash-linux"
                    ];
                  };
                };
              };
            }
          ];
        };

        testScript = ''
          machine.wait_for_unit("default.target")

          machine.succeed("su -- testbed -c 'test -e ~/.agents/skills/bash-pro/SKILL.md'")
          machine.succeed("su -- testbed -c 'test -e ~/.agents/skills/bash-linux/SKILL.md'")
          machine.fail("su -- testbed -c 'test -e ~/.agents/skills/api-designer/SKILL.md'")
        '';
      };
    };
}
