/**
  # home.biapy.ai.agent-skills tests

  ## 🙇 Acknowledgements

  - [NixOS VM tests @ Official NixOS Wiki](https://wiki.nixos.org/wiki/NixOS_VM_tests).
  - [Testing Modules @ Nix-Book](https://ekala-project.github.io/nix-book/ch09-08-testing-modules.html).
*/
{
  inputs,
  ...
}:
{
  perSystem =
    { pkgs, ... }:
    {
      checks."home.biapy.ai.agent-skills" = pkgs.testers.runNixOSTest {
        name = "home.biapy.ai.agent-skills";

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
                  ../../../../home/_biapy/ai/agent-skills.nix
                  ../../../../home/_biapy/ai/skills.nix
                  ../../../../home/_biapy/mcp/context7.nix
                  ../../../../home/_biapy/programs/ctx7.nix
                  ../../../../home/_biapy/programs/skills.nix
                ];
                biapy.ai.agent-skills.enable = true;
                biapy.mcp.context7.apiKey = "context7-test-key";
              };
            }
          ];
        };

        testScript = ''
          machine.wait_for_unit("default.target")
          machine.succeed("su -- testbed -c 'which ctx7'")
          machine.succeed("su -- testbed -c 'which skills'")
        '';
      };
    };
}
