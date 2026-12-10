/**
  # home.biapy.xdg.userDirs tests

  - [Testing Modules @ Nix-Book](https://ekala-project.github.io/nix-book/ch09-08-testing-modules.html).
*/
{ inputs, ... }:
{
  perSystem =
    { pkgs, ... }:
    {
      checks."home.biapy.xdg.userdirs" = pkgs.testers.runNixOSTest {
        name = "home.biapy.xdg.userdirs";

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
                  ../../../../home/_biapy/user/language.nix
                  ../../../../home/_biapy/xdg/userdirs.nix
                ];
                biapy = {
                  user.language = "english";
                  xdg.userDirs.enable = true;
                };
              };
            }
          ];
        };

        testScript = ''
          machine.wait_for_unit("default.target")

          # XDG user dirs config is generated
          machine.succeed("su -- testbed -c 'test -e ~/.config/user-dirs.dirs'")
          machine.succeed("su -- testbed -c 'grep -q \"XDG_DOWNLOAD_DIR\" ~/.config/user-dirs.dirs'")
          machine.succeed("su -- testbed -c 'grep -q \"Downloads\" ~/.config/user-dirs.dirs'")
        '';
      };
    };
}
