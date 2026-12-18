/**
  # biapy-parts NixOS modules
*/
localFlake:
{ lib, ... }:
let
  inherit (lib.modules) mkDefault;
in
{
  nixpkgs.overlays = [ localFlake.overlays.default ];

  # Don't import OS-level stylix in user-level Home Manager.
  # It conflicts with OS-level overlays.
  stylix.homeManagerIntegration.autoImport = false;

  biapy.presets.system.enable = true;

  home-manager = {
    useGlobalPkgs = mkDefault true;
    useUserPackages = mkDefault true;

    sharedModules = [ localFlake.homeModules.default ];
  };

  # This will automatically import SSH keys as age keys
  sops.age.sshKeyPaths = mkDefault [
    "/etc/ssh/ssh_host_ed25519_key"
    # path for nixos-anywhere --extra-files option.
    "/mnt/etc/ssh/ssh_host_ed25519_key"
  ];

  users.mutableUsers = mkDefault false;
}
