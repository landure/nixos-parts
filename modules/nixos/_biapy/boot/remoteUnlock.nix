/**
  # Remote LUKS disk unlocking

  Configure SSH access in initrd to unlock LUKS-encrypted disks remotely
  during boot.

  ## 🛠️ Tech Stack

  - [OpenSSH homepage](https://www.openssh.org/).

  ## 📝 Documentation

  ### ❄️ NixOS

  - [boot.initrd.network @ NixOS reference](https://search.nixos.org/options?query=boot.initrd.network).
  - [boot.initrd.network.ssh @ NixOS reference](https://search.nixos.org/options?query=boot.initrd.network.ssh).
  - [boot.initrd.systemd.network @ NixOS reference](https://search.nixos.org/options?query=boot.initrd.systemd.network).

  ### sops-nix

  - [sops-nix @ GitHub](https://github.com/Mic92/sops-nix).

  ## 🙇 Acknowledgements

  - [Remote disk unlocking @ Official NixOS Wiki](https://wiki.nixos.org/wiki/Remote_disk_unlocking).
*/
{
  config,
  lib,
  ...
}:
let
  inherit (lib.modules) mkDefault mkIf mkMerge;
  inherit (lib.options) mkEnableOption mkOption;
  inherit (lib.types)
    listOf
    nullOr
    port
    str
    ;

  cfg = config.biapy.boot.remoteUnlock;

  hostKeySecret = "initrd/ssh_host_ed25519_key";
  authorizedKeysSecret = "initrd/ssh_authorized_keys";
  hostKeyPath = "/etc/secrets/initrd/ssh_host_ed25519_key";
  authorizedKeysPath = "/etc/secrets/initrd/ssh_authorized_keys";
in
{
  options.biapy.boot.remoteUnlock = {
    enable = mkEnableOption "Remote LUKS disk unlocking via SSH in initrd";

    port = mkOption {
      type = port;
      default = 22;
      description = "SSH port for the initrd unlock daemon.";
    };

    authorizedKeys = mkOption {
      type = listOf str;
      default = [ ];
      description = ''
        Extra SSH public keys authorized to unlock the disk in initrd.
        SSH host key and authorized keys are also read from default sops-nix
        secrets `initrd/ssh_host_ed25519_key` and `initrd/ssh_authorized_keys`.
      '';
    };

    shell = mkOption {
      type = nullOr str;
      default = "/bin/systemd-tty-ask-password-agent";
      description = ''
        Shell for the initrd root user. Defaults to the systemd password
        agent so SSH logins can unlock LUKS volumes.
      '';
    };

    availableKernelModules = mkOption {
      type = listOf str;
      default = [ ];
      description = ''
        Kernel modules required by the network card in initrd.
      '';
    };
  };

  config = mkIf cfg.enable (mkMerge [
    {
      boot = {
        initrd = {
          inherit (cfg) availableKernelModules;

          network = {
            enable = mkDefault true;
            ssh = {
              enable = mkDefault true;
              port = mkDefault cfg.port;
              hostKeys = [ hostKeyPath ];
              inherit (cfg) authorizedKeys;
              authorizedKeyFiles = [ authorizedKeysPath ];
            };
          };

          # sops-nix decrypts at activation; initrd build needs the file present.
          secrets = {
            ${hostKeyPath} = config.sops.secrets.${hostKeySecret}.path;
            ${authorizedKeysPath} = config.sops.secrets.${authorizedKeysSecret}.path;
          };

          systemd = {
            enable = mkDefault true;
            network.enable = mkDefault true;
          };
        };
      };

      # Secrets come from default sops-nix (sops.defaultSopsFile).
      sops.secrets = {
        ${hostKeySecret}.path = hostKeyPath;
        ${authorizedKeysSecret}.path = authorizedKeysPath;
      };
    }

    (mkIf (cfg.shell != null) {
      boot.initrd.systemd.users.root.shell = mkDefault cfg.shell;
    })
  ]);
}
