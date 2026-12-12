/**
  # home.biapy.skills.wondelai-skills tests
*/
{ inputs, ... }:
{
  perSystem =
    { pkgs, ... }:
    {
      checks."home.biapy.skills.wondelai-skills" = pkgs.testers.runNixOSTest {
        name = "home.biapy.skills.wondelai-skills";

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
                  ../../../../home/_biapy/skills/wondelai-skills.nix
                ];
                biapy = {
                  ai.skills.enable = true;
                  skills.wondelai-skills = {
                    enable = true;
                    skills = [
                      "clean-code"
                      "system-design"
                    ];
                  };
                };
              };
            }
          ];
        };

        testScript = ''
          machine.wait_for_unit("default.target")

          machine.succeed("su -- testbed -c 'test -e ~/.agents/skills/clean-code/SKILL.md'")
          machine.succeed("su -- testbed -c 'test -e ~/.agents/skills/system-design/SKILL.md'")
          machine.fail("su -- testbed -c 'test -e ~/.agents/skills/ux-heuristics/SKILL.md'")
        '';
      };
    };
}
