/**
  # Private IWD Networks Module

  Deploys sops-nix encrypted PSK files for IWD (iwd) to `/var/lib/iwd/`.

  Each file in `./secrets/private/iwd/` matching `<network>.psk` is decrypted
  and placed at `/var/lib/iwd/<network>.psk`, owned by root with mode 0600.

  The `networks` option defaults to the list of `.psk` filenames discovered in
  `secrets/private/iwd/` at evaluation time. Override it to restrict which
  networks are deployed on a given host.

  Example usage in a host configuration:

  ```nix
  biapy.private.iwd.enable = true;
  # Or restrict to specific networks:
  biapy.private.iwd = {
    enable = true;
    networks = [ "home_network" "office_wifi" ];
  };
  ```
*/
{
  config,
  lib,
  self,
  ...
}:
let
  inherit (lib.attrsets) attrNames listToAttrs;
  inherit (lib.filesystem) pathIsDirectory pathIsRegularFile;
  inherit (lib.lists) filter isList;
  inherit (lib.modules) mkIf;
  inherit (lib.options) mkEnableOption mkOption;
  inherit (lib.strings) isString hasSuffix removeSuffix;
  inherit (lib.trivial) pathExists;
  inherit (lib.types)
    listOf
    nullOr
    str
    path
    ;

  # Discover network names from .psk filenames in the secrets directory
  listIwdNetworks =
    dir:
    if pathIsDirectory dir then
      map (removeSuffix ".psk") (filter (hasSuffix ".psk") (attrNames (builtins.readDir dir)))
    else
      null;

  # Build one sops secret entry deploying the PSK file directly into /var/lib/iwd/
  buildSopsSecretFromFile =
    name:
    assert isString name;
    pskFile:
    assert pathIsRegularFile pskFile;
    {
      name = "private/iwd/${name}";
      value = {
        sopsFile = pskFile;
        format = "binary";
        path = "/var/lib/iwd/${name}.psk";
        owner = "root";
        mode = "0600";
      };
    };

  # Build one sops secret entry deploying the PSK file directly into /var/lib/iwd/
  buildSopsSecretFromName =
    name:
    assert isString name;
    let
      pskFile = cfg.sopsIwdPsksPath + "/${name}.psk";
    in
    buildSopsSecretFromFile name pskFile;

  buildSopsSecrets =
    names:
    assert isList names;
    listToAttrs (map buildSopsSecretFromName names);

  cfg = config.biapy.private.iwd;

in
{
  options.biapy.private.iwd = {
    enable = mkEnableOption "private IWD networks via sops-nix secrets" // {
      default = config.networking.wireless.iwd.enable && pathExists cfg.sopsIwdPsksPath;
      defaultText = "true when secrets/private/iwd/*.psk exists in the flake";
    };

    sopsIwdPsksPath = mkOption {
      type = path;
      description = "Path to the sops-encrypted Wireless secrets file.";
      default = self.outPath + "/secrets/private/iwd";
    };

    networks = mkOption {
      type = nullOr (listOf str);
      default = listIwdNetworks cfg.sopsIwdPsksPath;
      defaultText = "network names derived from .psk filenames in cfg.sopsIwdPsksPath";
      description = "IWD network names to deploy (PSK filename without the .psk extension).";
    };
  };

  config = mkIf (cfg.enable && config.networking.wireless.iwd.enable && null != cfg.networks) {
    # Deploy each PSK file directly to /var/lib/iwd/<name>.psk
    sops.secrets = buildSopsSecrets cfg.networks;
  };
}
