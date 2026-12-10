/**
  # home.biapy.programs.zsh tests
*/
{ inputs, ... }:
{
  perSystem =
    { pkgs, ... }:
    {
      checks."biapy.programs.zsh" = pkgs.testers.runNixOSTest {
        name = "biapy.programs.zsh";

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
                  ../../../../home/_biapy/programs/zsh.nix
                ];
                biapy.programs.zsh.enable = true;
              };
            }
          ];
        };

        testScript = ''
          machine.wait_for_unit("default.target")

          machine.succeed("su -- testbed -c 'test -e ~/.config/zsh/.zshrc'")
        '';
      };
    };
}
