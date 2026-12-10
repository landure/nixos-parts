/**
  # home.biapy.skills.ponytail tests
*/
{ inputs, ... }:
{
  perSystem =
    { pkgs, ... }:
    {
      checks."biapy.skills.ponytail" = pkgs.testers.runNixOSTest {
        name = "biapy.skills.ponytail";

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
                    ../../../../home/_biapy/skills/ponytail.nix
                  ];

                  options.programs.opencode.settings = lib.mkOption {
                    type = lib.types.anything;
                    default = { };
                  };

                  config.biapy = {
                    ai.skills.enable = true;
                    skills.ponytail.enable = true;
                  };
                };
            }
          ];
        };

        testScript = ''
          machine.wait_for_unit("default.target")

          machine.succeed("su -- testbed -c 'test -e ~/.agents/skills/ponytail/SKILL.md'")
        '';
      };
    };
}
