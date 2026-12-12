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

  biapyHomeModule = flake': _: {
    # nixpkgs.overlays = [
    #   flake'.self.overlays.default
    # ];
    imports = [
      flake'.inputs.sops-nix.homeManagerModules.sops
      flake'.inputs.nix-index-database.homeModules.default
      flake'.inputs.lan-mouse.homeManagerModules.default
      flake'.inputs.stylix.homeModules.stylix
      flake'.inputs.spicetify-nix.homeManagerModules.spicetify
      flake'.inputs.sofka.homeManagerModules.default
      (flake'.inputs.import-tree ./_biapy)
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
              lan-mouse = flake'.inputs.lan-mouse.packages.${system};
              llm-agents = flake'.inputs.llm-agents.packages.${system};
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
              lan-mouse
              llm-agents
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
    };

    homeModules = config.flake.modules.homeManager;

    nixConfig = {
      # llm-agents binary cache
      extra-substituters = [ "https://cache.numtide.com" ];
      extra-trusted-public-keys = [ "niks3.numtide.com-1:DTx8wZduET09hRmMtKdQDxNNthLQETkc/yaX7M4qK0g=" ];
    };

    tests = {
      modules.home = {
        "test: declares modules.homeManager.biapy" = {
          expr = config.flake.modules.homeManager ? biapy;
          expected = true;
        };

        "test: declares modules.homeManager.default" = {
          expr = config.flake.modules.homeManager ? default;
          expected = true;
        };
      };

      homeModules.biapy = {
        "test: declares flake.homeModules.biapy" = {
          expr = config.flake.homeModules ? biapy;
          expected = true;
        };
      };
    };
  };
}
