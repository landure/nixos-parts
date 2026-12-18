/**
  # Flake base

  ## 🛠️ Tech Stack

  - [flake-parts homepage](https://flake.parts/)
    ([flake-parts @ GitHub](https://github.com/hercules-ci/flake-parts)).
    - [pkgs-by-name for flake.parts @ GitHub](https://github.com/drupol/pkgs-by-name-for-flake-parts).

  ## 📝 Documentation

  - [flake-parts.flakeModules @ flake-parts](https://flake.parts/options/flake-parts-flakemodules).
  - [pkgs-by-name-for-flake-parts @ flake-parts](https://flake.parts/options/pkgs-by-name-for-flake-parts.html).

  ## 🙇 Acknowledgements

  - [Dendrix](https://dendrix.oeiuwq.com/index.html).
*/
{
  inputs,
  self,
  withSystem,
  ...
}:
let
  # This overlay adds this flake packages to pkgs.
  # When use, install this flake packages with pkgs.biapy-parts.<package>
  biapy-parts_overlay =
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
        }
      )
    )
      {
        # this is flake'
        inherit (self) packages;
      };
in
{
  # Add this flake path to modules arguments.
  # This usefull for linters checks.
  _module.args.root = ../.;

  flake = {
    overlays = {
      default = biapy-parts_overlay;
      biapy-parts = biapy-parts_overlay;
    };
  };

  imports = with inputs; [
    # makes deduplication and disabledModules work
    # (inputs.flake-parts.flakeModules.flakeModules or {})
    pkgs-by-name-for-flake-parts.flakeModule
    flake-parts.flakeModules.modules
  ];

  systems = [
    "x86_64-linux"
    # "aarch64-linux"
    # "aarch64-darwin"
    # "x86_64-darwin"
  ];

  perSystem =
    { pkgs, system, ... }:
    {
      formatter = pkgs.nixfmt-rs;

      # Load a new pkgs for this flake, with allowUnfree set, and biapy-parts overlay loaded.
      _module.args.pkgs = import inputs.nixpkgs {
        inherit system;
        config.allowUnfree = true;
        overlays = [
          inputs.self.overlays.biapy-parts
          inputs.self.overlays.biapy-parts-home
        ];
      };

      # pkgs-by-name-for-flake-parts setting
      pkgsDirectory = ../packages;
    };
}
