/**
  # home.biapy.skills.obra-the-elements-of-style tests
*/
{ inputs, ... }:
{
  perSystem =
    { pkgs, ... }:
    {
      checks."home.biapy.skills.obra-the-elements-of-style" = pkgs.testers.runNixOSTest {
        name = "home.biapy.skills.obra-the-elements-of-style";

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
                  ../../../../home/_biapy/skills/obra-the-elements-of-style.nix
                ];
                biapy = {
                  ai.skills.enable = true;
                  skills.obra-the-elements-of-style.enable = true;
                };
              };
            }
          ];
        };

        testScript = ''
          machine.wait_for_unit("default.target")

          machine.succeed(
              "su -- testbed -c 'test -e ~/.agents/skills/writing-clearly-and-concisely/SKILL.md'"
          )
          machine.succeed(
              "su -- testbed -c 'test -e ~/.agents/skills/writing-clearly-and-concisely/elements-of-style.md'"
          )
        '';
      };
    };
}
