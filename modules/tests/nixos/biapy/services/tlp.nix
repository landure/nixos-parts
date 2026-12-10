/**
  # nixos.biapy.services.tlp tests
*/
_: {
  perSystem =
    { pkgs, ... }:
    {
      checks."biapy.services.tlp" = pkgs.testers.runNixOSTest {
        name = "biapy.services.tlp";

        nodes.machine =
          { lib, ... }:
          {
            imports = [
              ../../../../nixos/_biapy/services/tlp.nix
            ];

            options.biapy.facter.detected.laptop.enable = lib.mkEnableOption "laptop detected";

            config = {
              biapy.facter.detected.laptop.enable = true;
              biapy.services.tlp.enable = true;
            };
          };

        testScript = ''
          machine.wait_for_unit("default.target")

          machine.succeed("systemctl cat tlp.service >/dev/null")
        '';
      };
    };
}
