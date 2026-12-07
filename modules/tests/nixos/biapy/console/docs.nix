/**
  # nixos.biapy.console.docs tests

  ## 🙇 Acknowledgements

  - [NixOS VM tests @ Official NixOS Wiki](https://wiki.nixos.org/wiki/NixOS_VM_tests).
  - [Integration testing with NixOS virtual machines @ nix.dev](https://nix.dev/tutorials/nixos/integration-testing-using-virtual-machines.html).
*/
_: {
  perSystem =
    { pkgs, ... }:
    {
      checks."nixos.biapy.console.docs" = pkgs.testers.runNixOSTest {
        name = "nixos.biapy.console.docs";

        nodes.machine =
          { config, ... }:
          {
            imports = [
              ../../../../nixos/_biapy/console/docs.nix
            ];

            biapy.console.docs.enable = true;

            # expose the evaluated values for the test to assert on
            environment.etc = {
              "biapy-console-docs/documentation-enable".text = if config.documentation.enable then "1" else "0";
              "biapy-console-docs/man-enable".text = if config.documentation.man.enable then "1" else "0";
              "biapy-console-docs/man-cache".text = if config.documentation.man.cache.enable then "1" else "0";
              "biapy-console-docs/man-db".text = if config.documentation.man.man-db.enable then "1" else "0";
              "biapy-console-docs/info-enable".text = if config.documentation.info.enable then "1" else "0";
              "biapy-console-docs/dev-enable".text = if config.documentation.dev.enable then "1" else "0";
              "biapy-console-docs/doc-enable".text = if config.documentation.doc.enable then "1" else "0";
              "biapy-console-docs/nixos-enable".text = if config.documentation.nixos.enable then "1" else "0";
            };
          };

        testScript = ''
          machine.wait_for_unit("default.target")

          # cheatsheets and man-page packages are installed
          machine.succeed("command -v man")
          machine.succeed("command -v tldr")
          machine.succeed("command -v cht.sh")

          # documentation options are set
          machine.succeed("grep -qx '1' /etc/biapy-console-docs/documentation-enable")
          machine.succeed("grep -qx '1' /etc/biapy-console-docs/man-enable")
          machine.succeed("grep -qx '1' /etc/biapy-console-docs/man-cache")
          machine.succeed("grep -qx '1' /etc/biapy-console-docs/man-db")
          machine.succeed("grep -qx '1' /etc/biapy-console-docs/info-enable")
        '';
      };
    };
}
