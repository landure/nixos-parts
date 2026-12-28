/**
  # Home Manager flake modules

  ## 🛠️ Tech Stack

  - [Home Manager homepage](https://home-manager.dev/)
    ([Home Manager @ GitHub](https://github.com/nix-community/home-manager)).
  - [Stylix homepage](https://nix-community.github.io/stylix)
    ([Stylix @ GitHub](https://github.com/nix-community/stylix)).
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
  withSystem,
  ...
}:
let
  flake' = {
    inherit inputs;
    self = { inherit (self) homeModules overlays; };
  };

  # Turn-off stylix import by biapy-parts' default home module.
  # prevent stylix config conflicts.
  # This module is added to shared HomeManager module by this flake nixos Module
  _biapyHomeModuleWithoutStylix = flake': _: {
    # nixpkgs.overlays = [
    #   flake'.self.overlays.default
    # ];
    imports = [
      flake'.inputs.sops-nix.homeManagerModules.sops
      flake'.inputs.nix-index-database.homeModules.default
      flake'.inputs.lan-mouse.homeManagerModules.default
      flake'.inputs.spicetify-nix.homeManagerModules.spicetify
      flake'.inputs.sofka.homeManagerModules.default
      (flake'.inputs.import-tree ./_biapy)
    ];
  };

  # Home module for consumption by generic linux.
  biapyHomeModule = flake': _: {
    imports = [
      flake'.self.homeModules._biapyWithoutStylix
      flake'.inputs.stylix.homeModules.stylix
    ];
  };
in
{
  flake = {
    overlays.biapy-parts-home =
      (
        flake': final: prev:
        withSystem prev.stdenv.hostPlatform.system (
          { config, system, ... }:
          {
            unstable = import flake'.inputs.nixpkgs-unstable {
              inherit system;
              nixpkgs.config = config.nixpkgs.config;
            };
            biapy-parts = flake'.packages.${system};
            biapy-parts-inputs = {
              dbdelve = flake'.inputs.dbdelve.packages.${system};
              flyline = flake'.inputs.flyline.packages.${system};
              hyperbox = flake'.inputs.hyperbox.packages.${system};
              lan-mouse = flake'.inputs.lan-mouse.packages.${system};
              llm-agents = flake'.inputs.llm-agents.packages.${system};
              nyala = flake'.inputs.nyala.packages.${system};
              quien = flake'.inputs.quien.packages.${system};
              sofka = flake'.inputs.sofka.packages.${system};
              spicetify-nix = flake'.inputs.spicetify-nix.legacyPackages.${system};
            };
          }
        )
      )
        {
          inputs = {
            inherit (inputs)
              nixpkgs-unstable
              dbdelve
              flyline
              hyperbox
              lan-mouse
              llm-agents
              nyala
              quien
              sofka
              spicetify-nix
              ;
          };
          inherit (self) packages;
        };

    modules.homeManager = {
      default = config.flake.modules.homeManager.biapy;
      biapy = biapyHomeModule flake';
      _biapyWithoutStylix = _biapyHomeModuleWithoutStylix flake';
    };

    homeModules = config.flake.modules.homeManager;

    nixConfig = {
      # llm-agents binary cache
      extra-substituters = [ "https://cache.numtide.com" ];
      extra-trusted-public-keys = [ "niks3.numtide.com-1:DTx8wZduET09hRmMtKdQDxNNthLQETkc/yaX7M4qK0g=" ];
    };
  };
}
