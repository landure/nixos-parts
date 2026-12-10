/**
  # nixos.biapy.services.flatpak tests
*/
_: {
  perSystem =
    { pkgs, ... }:
    {
      checks."biapy.services.flatpak" = pkgs.testers.runNixOSTest {
        name = "biapy.services.flatpak";

        nodes.machine =
          { lib, ... }:
          {
            imports = [
              ../../../../nixos/_biapy/services/flatpak.nix
            ];

            options.biapy.xdg.portal.enable = lib.mkEnableOption "XDG portal";

            config = {
              biapy.services.flatpak.enable = true;
              xdg.portal = {
                enable = true;
                extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
                config.common.default = "*";
              };
            };
          };

        testScript = ''
          machine.wait_for_unit("default.target")

          machine.succeed("systemctl cat flatpak-system-helper.service >/dev/null")
        '';
      };
    };
}
