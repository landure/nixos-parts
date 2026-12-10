/**
  # nixos.biapy.virtualisation.podman tests
*/
_: {
  perSystem =
    { pkgs, ... }:
    {
      checks."nixos.biapy.virtualisation.podman" = pkgs.testers.runNixOSTest {
        name = "nixos.biapy.virtualisation.podman";

        nodes.machine = _: {
          imports = [
            ../../../../nixos/_biapy/virtualisation/podman.nix
          ];

          biapy.virtualisation.podman.enable = true;
        };

        testScript = ''
          machine.wait_for_unit("default.target")

          machine.succeed("which podman")
          machine.succeed("which docker")
          machine.succeed("systemctl cat podman.socket >/dev/null")
        '';
      };
    };
}
