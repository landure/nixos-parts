/**
  # nixos.biapy.services.auto-cpufreq tests
*/
_: {
  perSystem =
    { pkgs, ... }:
    {
      checks."biapy.services.auto-cpufreq" = pkgs.testers.runNixOSTest {
        name = "biapy.services.auto-cpufreq";

        nodes.machine =
          { lib, ... }:
          {
            imports = [
              ../../../../nixos/_biapy/services/auto-cpufreq.nix
            ];

            options.biapy.facter.detected.laptop.enable = lib.mkEnableOption "laptop detected";

            config = {
              biapy.facter.detected.laptop.enable = true;
              biapy.services.auto-cpufreq.enable = true;
            };
          };

        testScript = ''
          machine.wait_for_unit("default.target")

          machine.succeed("systemctl cat auto-cpufreq.service >/dev/null")
        '';
      };
    };
}
