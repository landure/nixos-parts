/**
  # home.biapy.services.ollama tests
*/
{ inputs, ... }:
{
  perSystem =
    { pkgs, ... }:
    {
      checks."biapy.services.ollama" = pkgs.testers.runNixOSTest {
        name = "biapy.services.ollama";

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
                { config, lib, ... }:
                {
                  imports = [
                    ../../../../home/_biapy/services/ollama.nix
                  ];

                  options.programs.opencode.settings = lib.mkOption {
                    type = lib.types.anything;
                    default = { };
                  };

                  config = {
                    biapy.services.ollama.enable = true;
                    services.ollama.enable = lib.mkForce false;
                    home.file."ollama-api".text = config.biapy.services.ollama.api-base;
                  };
                };
            }
          ];
        };

        testScript = ''
          machine.wait_for_unit("default.target")

          machine.succeed("su -- testbed -c 'grep -q \"http://\" ~/ollama-api'")
        '';
      };
    };
}
