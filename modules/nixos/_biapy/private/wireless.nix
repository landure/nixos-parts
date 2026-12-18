/**
  # Private Wireless Networks Module

  Manages wireless network configurations using a sops-nix encrypted secrets file.

  The secrets file uses `networking.wireless.sopsWirelessSecretsFile` format — key=value pairs,
  one per line.

  Example secrets file content:

  ```
  home_network=my-secret-psk
  office_network=office-psk
  ```

  ## 🛠️ Tech Stack

  - [WPA supplicant homepage](https://w1.fi/wpa_supplicant/).

  ## 📝 Documentation

  - [wpa_supplicant.conf example](https://git.w1.fi/cgit/hostap/plain/wpa_supplicant/wpa_supplicant.conf).
  - [sops-nix @ GitHub](https://github.com/Mic92/sops-nix).

  ### ❄️ NixOS

  - [networking.wireless.networks @ NixOS reference](https://search.nixos.org/options?query=networking.wireless.networks.).
  - [networking.wireless.secretsFile @ NixOS reference](https://search.nixos.org/options?query=networking.wireless.secretsFile).

  ## 🙇 Acknowledgements

  - [#604: Nested secrets in json format do not pass manifest test @ sops-nix's GitHub](https://github.com/Mic92/sops-nix/issues/604).
*/
{
  config,
  flake,
  lib,
  ...
}:
let
  inherit (lib.attrsets) attrNames isAttrs mergeAttrsList;
  inherit (flake.inputs) self;
  inherit (lib.lists)
    filter
    flatten
    optional
    ;
  inherit (lib.modules) mkDefault mkIf mkMerge;
  inherit (lib.options) mkEnableOption mkOption;
  inherit (lib.strings)
    concatStringsSep
    fromJSON
    isString
    readFile
    ;
  inherit (lib.trivial) pathExists;
  inherit (lib.types) listOf path str;

  readWirelessJsonConfig = path: if pathExists path then fromJSON (readFile path) else { };

  listWirelessNetworkNames =
    wirelessConfig:
    assert isAttrs wirelessConfig;
    filter (name: "sops" != name) (attrNames wirelessConfig);

  # Placeholder function to creake a wpa_supplicant external file storage key name from network name.
  getWirelessNetworkExtKey = name: name;

  getNetworkConfig =
    network_name:
    assert isString network_name;
    assert wireless_config ? ${network_name};
    wireless_config.${network_name};

  buildWirelessNetworkSopsSecrets =
    network_name:
    assert isString network_name;
    let
      network_config = getNetworkConfig network_name;
    in
    (optional (network_config ? psk) {
      "networking/wireless/${network_name}/psk" = {
        sopsFile = cfg.sopsWirelessSecretsFile;
        # Use YAML parser to read JSON nested secrets. (JSON format is used since Nix doesn't read YAML)
        format = "yaml";
        key = "${network_name}/psk";
      };
    })
    ++ (optional (network_config ? password) {
      "networking/wireless/${network_name}/password" = {
        sopsFile = cfg.sopsWirelessSecretsFile;
        # Use YAML parser to read JSON nested secrets. (JSON format is used since Nix doesn't read YAML)
        format = "yaml";
        key = "${network_name}/password";
      };
    });

  buildWirelessNetworkSopsTemplate =
    name:
    assert isString name;
    let
      network_config = getNetworkConfig name;
      ext_key = getWirelessNetworkExtKey name;
    in
    (optional (network_config ? psk)
      "${ext_key}_psk=${config.sops.placeholder."networking/wireless/${name}/psk"}"
    )
    ++ (optional (network_config ? password)
      "${ext_key}_password=${config.sops.placeholder."networking/wireless/${name}/password"}"
    );

  buildNetworkingWirelessNetworkParameter =
    network_name:
    assert isString network_name;
    option_name:
    assert isString option_name;
    let
      network_config = getNetworkConfig network_name;
    in
    optional (network_config ? ${option_name}) {
      ${option_name} = mkDefault network_config.${option_name};
    };

  # Build the networking.wireless.networks attrset from our simplified config
  buildNetworkingWirelessNetwork =
    network_name:
    assert isString network_name;
    let
      network_config = getNetworkConfig network_name;
      ext_key = getWirelessNetworkExtKey network_name;
    in
    {
      "${network_name}" = mergeAttrsList (flatten [
        (optional (network_config ? psk) { pskRaw = mkDefault "ext:${ext_key}_psk"; })

        (map buildNetworkingWirelessNetworkParameter [
          "ssid"
          "priority"
          "hidden"
          "extraConfig"
          "bssid"
          "authProtocols"
          "auth"
        ])
      ]);
    };

  cfg = config.biapy.private.wireless;

  wireless_config = readWirelessJsonConfig cfg.sopsWirelessSecretsFile;
  configured_networks = listWirelessNetworkNames wireless_config;

  sops_secrets = mergeAttrsList (flatten (map buildWirelessNetworkSopsSecrets cfg.networks));
  sops_template = concatStringsSep "\n" (flatten (map buildWirelessNetworkSopsTemplate cfg.networks));

  networking_wireless_networks = map buildNetworkingWirelessNetwork cfg.networks;
in
{
  options.biapy.private.wireless = {
    enable = mkEnableOption "private wireless networks via sops-nix secrets" // {
      default = config.networking.wireless.enable && pathExists cfg.sopsWirelessSecretsFile;
    };

    sopsWirelessSecretsFile = mkOption {
      type = path;
      description = "Path to the sops-encrypted Wireless secrets file.";
      default = self + /secrets/private/wireless.json;
    };

    networks = mkOption {
      type = listOf str;
      default = configured_networks;
      defaultText = "List of root keys of `secrets/private/wireless.json`";
      description = "names (ssid) of Wireless networks in `sopsWirelessSecretsFile` to configure.";
    };
  };

  config = mkIf cfg.enable {
    sops.secrets = sops_secrets;

    sops.templates."networking.wireless.secretsFile".content = sops_template;

    networking.wireless = {
      networks = mkMerge networking_wireless_networks;
      secretsFile = mkDefault config.sops.templates."networking.wireless.secretsFile".path;
    };
  };
}
