{
  gum,
  kubecolor,
  skim,
  writeShellApplication,
}:
writeShellApplication {
  name = "k8-api-version";
  runtimeInputs = [
    gum
    kubecolor
    skim
  ];
  text = builtins.readFile ../chezmoi-dot-files/private_dot_local/bin/k8-api-version.sh;
}
