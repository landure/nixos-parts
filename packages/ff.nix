{
  bat,
  biapy-parts,
  fzf,
  gum,
  writeShellApplication,
}:
let
  inherit (biapy-parts) fdf;
in
writeShellApplication {
  name = "ff";
  runtimeInputs = [
    bat
    fdf
    fzf
    gum
  ];
  text = builtins.readFile ../chezmoi-dot-files/private_dot_local/bin/ff.sh;
}
