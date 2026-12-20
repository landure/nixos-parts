/**
  # biapy-parts NixOS modules
*/
{
  config,
  inputs,
  lib,
  ...
}:
let
  inherit (lib.modules) mkDefault;
  inherit (lib.lists) optionals;
in
{
  config = {
    nixpkgs.overlays = [
      inputs.biapy-parts.overlays.biapy-parts-home
    ];

    # Don't import OS-level stylix in user-level Home Manager.
    # It conflicts with OS-level overlays.
    # stylix.homeManagerIntegration.autoImport = mkDefault false;

    biapy.presets.system.enable = mkDefault true;

    home-manager = {
      useGlobalPkgs = mkDefault true;
      useUserPackages = mkDefault true;

      sharedModules = [
        inputs.biapy-parts.homeModules.default
        # Turn-off stylix import by biap-parts' default home module.
        # prevent stylix config conflicts.
        { disabledModules = [ inputs.stylix.homeModules.stylix ]; }
      ]
      # Prevent loading stylix overlays in user-level Home Manager
      ++ optionals (config.home-manager.useGlobalPkgs or false) [
        { stylix.overlays.enable = false; }
      ];
    };

    # This will automatically import SSH keys as age keys
    sops.age.sshKeyPaths = [
      "/etc/ssh/ssh_host_ed25519_key"
      # path for nixos-anywhere --extra-files option.
      "/mnt/etc/ssh/ssh_host_ed25519_key"
    ];

    users.mutableUsers = mkDefault false;
  };
}
