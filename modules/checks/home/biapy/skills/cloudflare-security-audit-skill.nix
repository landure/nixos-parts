/**
  # home.biapy.skills.cloudflare-security-audit-skill tests
*/
{ inputs, ... }:
{
  perSystem =
    { pkgs, ... }:
    {
      checks."biapy.skills.cloudflare-security-audit-skill" = pkgs.testers.runNixOSTest {
        name = "biapy.skills.cloudflare-security-audit-skill";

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
                  ../../../../home/_biapy/skills/cloudflare-security-audit-skill.nix
                ];
                biapy = {
                  ai.skills.enable = true;
                  skills.cloudflare-security-audit-skill.enable = true;
                };
              };
            }
          ];
        };

        testScript = ''
          machine.wait_for_unit("default.target")

          machine.succeed("su -- testbed -c 'test -e ~/.agents/skills/security-audit/SKILL.md'")
        '';
      };
    };
}
