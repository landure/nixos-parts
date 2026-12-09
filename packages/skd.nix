{
  biapy-parts,
  eza,
  gum,
  skim,
  writeShellApplication,
}:
let
  inherit (biapy-parts) fdd;
in
writeShellApplication {
  name = "skd";
  runtimeInputs = [
    fdd
    eza
    gum
    skim
  ];
  text = builtins.readFile ../chezmoi-dot-files/private_dot_local/bin/skd.sh;
}
