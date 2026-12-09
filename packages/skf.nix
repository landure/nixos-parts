{
  bat,
  biapy-parts,
  gum,
  skim,
  writeShellApplication,
}:
let
  inherit (biapy-parts) fdf;
in
writeShellApplication {
  name = "skf";
  runtimeInputs = [
    bat
    fdf
    gum
    skim
  ];
  text = builtins.readFile ../chezmoi-dot-files/private_dot_local/bin/skf.sh;
}
