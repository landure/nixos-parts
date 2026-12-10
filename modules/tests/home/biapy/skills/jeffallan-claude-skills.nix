/**
  # home.biapy.skills.jeffallan-claude-skills tests
*/
{ inputs, ... }:
{
  perSystem =
    { pkgs, ... }:
    {
      checks."biapy.skills.jeffallan-claude-skills" = pkgs.testers.runNixOSTest {
        name = "biapy.skills.jeffallan-claude-skills";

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
                  ../../../../home/_biapy/skills/jeffallan-claude-skills.nix
                ];
                biapy = {
                  ai.skills.enable = true;
                  skills.jeffallan-claude-skills.enable = true;
                };
              };
            }
          ];
        };

        testScript = ''
          machine.wait_for_unit("default.target")

          machine.succeed("su -- testbed -c 'test -e ~/.agents/skills/code-reviewer/SKILL.md'")
        '';
      };
    };
}
