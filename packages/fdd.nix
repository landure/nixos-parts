{
  coreutils,
  fd,
  writeShellApplication,
}:
writeShellApplication {
  name = "fdd";
  runtimeInputs = [
    coreutils
    fd
  ];
  text = builtins.readFile ../chezmoi-dot-files/private_dot_local/bin/fdd.sh;
}
