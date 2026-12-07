/**
  # nixos.biapy.boot.loader tests

  ## 🙇 Acknowledgements

  - [NixOS VM tests @ Official NixOS Wiki](https://wiki.nixos.org/wiki/NixOS_VM_tests).
  - [Integration testing with NixOS virtual machines @ nix.dev](https://nix.dev/tutorials/nixos/integration-testing-using-virtual-machines.html).
*/
{ inputs, ... }:
{
  perSystem =
    { pkgs, ... }:
    {
      checks."nixos.biapy.boot.loader" = pkgs.testers.runNixOSTest {
        name = "nixos.biapy.boot.loader";

        nodes.machine =
          { config, ... }:
          {
            imports = [
              ../../../../nixos/_biapy/boot/loader.nix
              inputs.bootvine.nixosModules.default
            ];

            biapy.boot.loader.enable = true;

            # expose the evaluated values for the test to assert on
            environment.etc = {
              "biapy-boot-loader/timeout".text = toString config.boot.loader.timeout;
              "biapy-boot-loader/grub-efi-support".text = if config.boot.loader.grub.efiSupport then "1" else "0";
              "biapy-boot-loader/grub-efi-install-as-removable".text =
                if config.boot.loader.grub.efiInstallAsRemovable then "1" else "0";
              "biapy-boot-loader/memtest86-enable".text =
                if config.boot.loader.grub.memtest86.enable then "1" else "0";
              "biapy-boot-loader/memtest86-params".text =
                builtins.concatStringsSep "\n" config.boot.loader.grub.memtest86.params;
              "biapy-boot-loader/plymouth-enable".text = if config.boot.plymouth.enable then "1" else "0";
              "biapy-boot-loader/plymouth-theme".text = config.boot.plymouth.theme;
              "biapy-boot-loader/kernel-params".text = builtins.concatStringsSep "\n" config.boot.kernelParams;
              "biapy-boot-loader/initrd-systemd".text = if config.boot.initrd.systemd.enable then "1" else "0";
              "biapy-boot-loader/bootvine".text = if config.services.bootvine.enable then "1" else "0";
            };
          };

        testScript = ''
          machine.wait_for_unit("default.target")

          machine.succeed("grep -qx '3' /etc/biapy-boot-loader/timeout")
          machine.succeed("grep -qx '1' /etc/biapy-boot-loader/grub-efi-support")
          machine.succeed("grep -qx '1' /etc/biapy-boot-loader/grub-efi-install-as-removable")
          machine.succeed("grep -qx '1' /etc/biapy-boot-loader/memtest86-enable")
          machine.succeed("grep -qx 'dark' /etc/biapy-boot-loader/memtest86-params")
          machine.succeed("grep -qx 'screen.mode=1024x768' /etc/biapy-boot-loader/memtest86-params")
          machine.succeed("grep -qx '1' /etc/biapy-boot-loader/plymouth-enable")
          machine.succeed("grep -qx 'nixos-bgrt' /etc/biapy-boot-loader/plymouth-theme")
          machine.succeed("grep -qx 'quiet' /etc/biapy-boot-loader/kernel-params")
          machine.succeed("grep -qx '1' /etc/biapy-boot-loader/initrd-systemd")
          machine.succeed("grep -qx '1' /etc/biapy-boot-loader/bootvine")
        '';
      };
    };
}
