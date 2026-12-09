{
  coreutils,
  fd,
  writeShellApplication,
}:
writeShellApplication {
  name = "fdf";
  runtimeInputs = [
    coreutils
    fd
  ];
  text = builtins.readFile ../chezmoi-dot-files/private_dot_local/bin/fdf.sh;
}
