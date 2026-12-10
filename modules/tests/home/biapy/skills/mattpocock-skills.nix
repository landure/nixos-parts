/**
  # home.biapy.skills.mattpocock-skills tests
*/
{ inputs, ... }:
{
  perSystem =
    { pkgs, ... }:
    {
      checks."biapy.skills.mattpocock-skills" = pkgs.testers.runNixOSTest {
        name = "biapy.skills.mattpocock-skills";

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
              home-manager.users.testbed =
                { lib, ... }:
                {
                  imports = [
                    ../../../../home/_biapy/ai/skills.nix
                    ../../../../home/_biapy/skills/mattpocock-skills.nix
                  ];

                  options.biapy.programs.gh.enable = lib.mkEnableOption "gh";

                  config.biapy = {
                    ai.skills.enable = true;
                    skills.mattpocock-skills.enable = true;
                  };
                };
            }
          ];
        };

        testScript = ''
          machine.wait_for_unit("default.target")

          machine.succeed("su -- testbed -c 'test -e ~/.agents/skills/tdd/SKILL.md'")
          machine.succeed("su -- testbed -c 'test -e ~/.agents/skills/grill-me/SKILL.md'")
        '';
      };
    };
}
