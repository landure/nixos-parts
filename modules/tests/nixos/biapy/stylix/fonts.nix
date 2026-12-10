/**
  # nixos.biapy.stylix.fonts tests
*/
_: {
  perSystem =
    { pkgs, ... }:
    {
      checks."biapy.stylix.fonts" = pkgs.testers.runNixOSTest {
        name = "biapy.stylix.fonts";

        nodes.machine =
          { config, lib, ... }:
          {
            imports = [
              ../../../../nixos/_biapy/stylix/fonts.nix
            ];

            options.stylix = {
              enable = lib.mkEnableOption "stylix";
              fonts = {
                serif = lib.mkOption { default = { }; };
                sansSerif = lib.mkOption { default = { }; };
                monospace = lib.mkOption { default = { }; };
                emoji = lib.mkOption { default = { }; };
              };
            };

            config = {
              biapy.stylix.fonts.enable = true;
              environment.etc."stylix-font-mono".text = config.stylix.fonts.monospace.name;
            };
          };

        testScript = ''
          machine.wait_for_unit("default.target")
          machine.succeed("grep -F 'FiraMono Nerd Font' /etc/stylix-font-mono")
        '';
      };
    };
}
