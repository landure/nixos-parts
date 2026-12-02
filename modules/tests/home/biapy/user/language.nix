{ inputs, ... }:
let
  mkLanguageNode = language: _: {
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
        home-manager.users.testbed = _: {
          imports = [
            ../../../../home/_biapy/user/country.nix
            ../../../../home/_biapy/user/language.nix
          ];

          biapy.user.language = language;
          targets.genericLinux.enable = true;
        };
      }
    ];
  };
in
{
  perSystem =
    { pkgs, ... }:
    {
      checks."home.biapy.user.language" = pkgs.testers.runNixOSTest {
        name = "home.biapy.user.language";

        nodes.machine = mkLanguageNode "french";

        testScript = ''
          machine.wait_for_unit("default.target")
          machine.succeed("grep -q fr_FR.UTF-8 /etc/profiles/per-user/testbed/etc/profile.d/hm-session-vars.sh")
          machine.succeed("grep -q LOCALE_ARCHIVE /etc/profiles/per-user/testbed/etc/profile.d/hm-session-vars.sh")
        '';
      };
    };
}
