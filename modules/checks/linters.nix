/**
  # nil

  An incremental analysis assistant for writing in Nix.

  ## 🛠️ Tech Stack

  - [nil @ GitHub](https://github.com/oxalica/nil).
  - [nixd @ GitHub](https://github.com/nix-community/nixd).
  - [nixf-diagnose @ GitHub](https://github.com/inclyc/nixf-diagnose).
  - [statix @ GitHub](https://github.com/oppiliappan/statix).
*/
{ root, ... }:
{
  perSystem =
    { lib, pkgs, ... }:
    let
      inherit (lib.strings) getName;
      inherit (pkgs) runCommand;

      runCheckCommand =
        package: command:
        runCommand (getName package)
          {
            buildInputs = [ package ];
          }
          ''
            shopt -s globstar

            ${command}
            touch "''${out}"
          '';

    in
    {
      checks = {
        nil-diagnostics = runCheckCommand pkgs.nil ''
          nil diagnostics --deny-warnings "${root}"/**/*.nix
        '';

        nixf-diagnose = runCheckCommand pkgs.nixf-diagnose ''
          nixf-diagnose "${root}"/**/*.nix
        '';

        statix = runCheckCommand pkgs.statix ''
          statix check "${root}"
        '';
      };
    };
}
