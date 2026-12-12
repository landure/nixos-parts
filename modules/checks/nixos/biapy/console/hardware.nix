/**
  # nixos.biapy.console.hardware tests

  ## 🙇 Acknowledgements

  - [NixOS VM tests @ Official NixOS Wiki](https://wiki.nixos.org/wiki/NixOS_VM_tests).
  - [Integration testing with NixOS virtual machines @ nix.dev](https://nix.dev/tutorials/nixos/integration-testing-using-virtual-machines.html).
*/
_: {
  perSystem =
    { pkgs, ... }:
    {
      checks."nixos.biapy.console.hardware" = pkgs.testers.runNixOSTest {
        name = "nixos.biapy.console.hardware";

        nodes.machine = _: {
          imports = [
            ../../../../nixos/_biapy/console/hardware.nix
          ];

          biapy.console.hardware.enable = true;
        };

        testScript = ''
          machine.wait_for_unit("default.target")

          # hardware tools are on PATH
          machine.succeed("command -v facter")
          machine.succeed("command -v lshw")
          machine.succeed("command -v nixos-facter")
        '';
      };
    };
}
