/**
  # nixos.biapy.users.sopsSecrets tests
*/
{ inputs, ... }:
{
  perSystem =
    { pkgs, ... }:
    {
      checks."biapy.users.sopsSecrets" = pkgs.testers.runNixOSTest {
        name = "nixos.biapy.users.sopsSecrets";

        nodes.machine = _: {
          imports = [
            inputs.sops-nix.nixosModules.sops
            ../../../../../nixos/_biapy_users/users.nix
            ../../../../../nixos/_biapy_users/sopsSecrets.nix
          ];
        };

        testScript = ''
          machine.wait_for_unit("default.target")
        '';
      };
    };
}
