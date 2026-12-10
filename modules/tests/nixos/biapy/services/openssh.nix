/**
  # nixos.biapy.services.openssh tests
*/
_: {
  perSystem =
    { pkgs, ... }:
    {
      checks."biapy.services.openssh" = pkgs.testers.runNixOSTest {
        name = "biapy.services.openssh";

        nodes.machine =
          { lib, ... }:
          {
            imports = [
              ../../../../nixos/_biapy/services/openssh.nix
            ];

            options.home-manager.users = lib.mkOption {
              type = lib.types.attrsOf lib.types.anything;
              default = { };
            };

            config.biapy.services.openssh.enable = true;
          };

        testScript = ''
          machine.wait_for_unit("sshd.service")
          machine.succeed("systemctl cat fail2ban.service >/dev/null")
        '';
      };
    };
}
