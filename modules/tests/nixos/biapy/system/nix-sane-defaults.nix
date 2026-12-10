/**
  # nixos.biapy.system.nix-sane-defaults tests
*/
_: {
  perSystem =
    { pkgs, ... }:
    {
      checks."biapy.system.nix-sane-defaults" = pkgs.testers.runNixOSTest {
        name = "biapy.system.nix-sane-defaults";

        nodes.machine = _: {
          imports = [
            ../../../../nixos/_biapy/programs/nh.nix
            ../../../../nixos/_biapy/system/nix-sane-defaults.nix
          ];

          biapy.system.nix-sane-defaults.enable = true;
        };

        testScript = ''
          machine.wait_for_unit("default.target")

          machine.succeed("grep -q 'experimental-features' /etc/nix/nix.conf")
          machine.succeed("grep -q 'nix-command' /etc/nix/nix.conf")
          machine.succeed("grep -q 'flakes' /etc/nix/nix.conf")
        '';
      };
    };
}
