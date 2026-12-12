/**
  # NixOS flake modules

  ## 🛠️ Tech Stack

  - [flake-parts homepage](https://flake.parts/)
    ([flake-parts @ GitHub](https://github.com/hercules-ci/flake-parts)).

  ## 📝 Documentation

  - [flake-parts.flakeModules @ flake-parts](https://flake.parts/options/flake-parts-flakemodules).

  ## 🙇 Acknowledgements

  - [Dendrix](https://dendrix.oeiuwq.com/index.html).
*/
{
  config,
  inputs,
  self,
  ...
}:
let
  flake' = {
    inputs = {
      inherit (inputs)
        import-tree
        home-manager
        nix-index-database
        sops-nix
        stylix
        bootvine
        nixos-wsl
        ;
    };
    self = { inherit (self) nixosModules overlays; };
  };

  biapyUsersNixOSModule = flake': _: {
    imports = [
      flake'.inputs.sops-nix.nixosModules.sops
      (flake'.inputs.import-tree ./_biapy_users)
    ];
  };

  biapyNixOSModule = flake': _: {
    # nixpkgs.overlays = [
    #   flake'.self.overlays.default
    # ];
    imports = [
      flake'.inputs.home-manager.nixosModules.home-manager
      flake'.inputs.nix-index-database.nixosModules.default
      flake'.inputs.sops-nix.nixosModules.sops
      flake'.inputs.stylix.nixosModules.stylix
      flake'.inputs.bootvine.nixosModules.default
      flake'.inputs.nixos-wsl.nixosModules.wsl
      (flake'.inputs.import-tree ./_biapy)
    ];
  };
in
{
  flake = {
    modules.nixos = {
      default = config.flake.modules.nixos.biapy;
      biapy = biapyNixOSModule flake';
      biapyUsers = biapyUsersNixOSModule flake';
    };

    nixosModules = config.flake.modules.nixos;

    tests = {
      "modules.nixos" = {
        "test: declares modules.nixos.biapy" = {
          expr = config.flake.modules.nixos ? biapy;
          expected = true;
        };

        "test: declares modules.nixos.default" = {
          expr = config.flake.modules.nixos ? default;
          expected = true;
        };
      };
    };
  };
}
