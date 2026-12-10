{
  biapy-parts,
  eza,
  fzf,
  gum,
  writeShellApplication,
}:
let
  inherit (biapy-parts) fdd;
in
writeShellApplication {
  name = "fzd";
  runtimeInputs = [
    eza
    fdd
    fzf
    gum
  ];
  text = builtins.readFile ../chezmoi-dot-files/private_dot_local/bin/fzd.sh;
}
