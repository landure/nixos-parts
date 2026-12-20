{
  writeShellApplication,
  gum,
  kmod,
  ripgrep,
  uutils-coreutils-noprefix,
}:
writeShellApplication {
  name = "modparams";
  runtimeInputs = [
    gum
    kmod
    ripgrep
    uutils-coreutils-noprefix
  ];
  text = builtins.readFile ../chezmoi-dot-files/private_dot_local/bin/modparams.sh;
}
