/**
  # Users' age keyFile

  Install users' ~/.config/sops/age/keys from NixOS install instead of Home Manager.
  This allows its use with Home Manager sops-nix.
*/
{
  config,
  inputs,
  lib,
  ...
}:
let
  inherit (lib.attrsets)
    attrValues
    mapAttrs
    mergeAttrsList
    ;
  inherit (lib.modules) mkIf;

  cfg = config.biapy.users.users;

  buildSopsSecret =
    username: userConfig:
    mkIf (null != userConfig.secretsSopsFile) {
      # Install users age keys indepently of Home Manager.
      # This allows Home Manager service to decrypt secrets.
      "${username}:sops-age-keys.txt" = {
        key = "config/sops/age/keys.txt";
        sopsFile = userConfig.secretsSopsFile;
        format = userConfig.secretsFormat;
        path = "${config.users.users.${username}.home}/.config/sops/age/keys.txt";
        owner = username;
      };
    };

  buildUsersAgeKeyFileSecrets = cfg: mergeAttrsList (attrValues (mapAttrs buildSopsSecret cfg));

  userAgeKeyFileModule =
    {
      config,
      lib,
      osConfig,
      ...
    }:
    {
      sops.age.keyFile =
        lib.mkDefault
          osConfig.sops.secrets."${config.home.username}:sops-age-keys.txt".path;
    };
in
{
  config = {
    sops.secrets = buildUsersAgeKeyFileSecrets cfg;

    home-manager.sharedModules = [
      inputs.sops-nix.homeManagerModules.sops
      userAgeKeyFileModule
    ];
  };
}
