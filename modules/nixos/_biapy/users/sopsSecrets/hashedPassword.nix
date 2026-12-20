# List of users for darwin or nixos system and their top-level configuration.
{
  config,
  lib,
  ...
}:
let
  inherit (lib.attrsets)
    attrValues
    mapAttrs
    mergeAttrsList
    ;
  inherit (lib.modules) mkDefault mkIf;

  cfg = config.biapy.users.users;

  buildSopsSecret =
    username: userConfig:
    mkIf (null != userConfig.secretsSopsFile) {
      "${username}:hashedPassword" = {
        neededForUsers = true;
        key = "hashedPassword";
        sopsFile = userConfig.secretsSopsFile;
        format = userConfig.secretsFormat;
        owner = "root";
        group = "root";
        mode = "0400";
      };
    };

  buildUsersHashedPasswordSecrets = cfg: mergeAttrsList (attrValues (mapAttrs buildSopsSecret cfg));
in
{
  config = {
    sops.secrets = buildUsersHashedPasswordSecrets cfg;

    users.users = mapAttrs (username: _: {
      hashedPasswordFile = mkDefault config.sops.secrets."${username}:hashedPassword".path;
    }) cfg;
  };
}
