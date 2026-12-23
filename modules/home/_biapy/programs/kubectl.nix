/**
  # kubectl

  `kubectl` is the Kubernetes command-line tool.

  ## 🛠️ Tech Stack

  - [kubectl @ GitHub](https://github.com/kubernetes/kubectl).
  - [kubecolor homepage](https://kubecolor.github.io/)
    ([kubecolor @ GitHub](https://github.com/kubecolor/kubecolor))
    is a `kubectl` wrapper used to add colors to its output.

  ## 📝 Documentation

  ### 🏠 Home Manager

  - [programs.kubecolor @ Home Manager documentation](https://nix-community.github.io/home-manager/options/home-manager/programs/kubecolor.html).
  - [programs.kubecolor @ NixOS reference](https://search.nixos.org/options?source=home_manager&query=programs.kubecolor.).

  ### 🎨 Stylix

  - [Kubecolor @ Stylix](https://nix-community.github.io/stylix/options/modules/kubecolor.html)
*/
{
  config,
  lib,
  pkgs,
  ...
}:
let
  inherit (lib.meta) getExe;
  inherit (lib.modules) mkDefault mkIf;
  inherit (lib.options) mkEnableOption;

  cfg = config.biapy.programs.kubectl;
in
{
  options.biapy.programs.kubectl.enable = mkEnableOption "kubectl";

  config = mkIf cfg.enable {
    home = {
      packages = [
        pkgs.kubectl
        pkgs.biapy-parts."k8s-api-version"
        pkgs.biapy-parts."k8s-api-resource"
        pkgs.biapy-parts."k8s-resource"
      ];

      shellAliases.k = mkDefault "kubectl";
    };

    programs = {
      bat.enable = mkDefault true;

      kubecolor = {
        enable = mkDefault true;
        enableAlias = mkDefault true;
        settings = {
          kubectl = getExe pkgs.kubectl;
          pager = "${getExe config.programs.bat.package} --plain";
        };
      };
    };
  };
}
